#!/bin/bash
# Rebuild this Profilarr database repo from the local Profilarr install,
# then commit and push it if anything changed.
#
#   ops/0...N  upstream database ops, copied from Profilarr's local clone
#   ops/N+1.profilarr-user-changes.sql
#              your personal changes (Profilarr "user" ops), exported read-only
#
# Profilarr itself is never modified: its database is read through a
# read-only SQLite backup into a temp directory.
#
# Usage:  scripts/sync.sh            build, verify, commit and push
#         NO_PUSH=1 scripts/sync.sh  build, verify and commit locally only
#         DRY_RUN=1 scripts/sync.sh  build and verify only; touch nothing
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PROFILARR_DATA="${PROFILARR_DATA:-/mnt/user/appdata/Profilarr/data}"
UPSTREAM_URL="${UPSTREAM_URL:-https://github.com/serversathome/profilarr}"
CRED_FILE="${CRED_FILE:-/mnt/user/appdata/profilarr-dictionary-sync/git-credentials}"
REPO_URL="https://github.com/zaylman/profilarr-dictionary"
NO_PUSH="${NO_PUSH:-0}"
DRY_RUN="${DRY_RUN:-0}"

log() { echo "[$(date '+%F %T')] $*"; }
die() { log "ERROR: $*"; exit 1; }

for bin in sqlite3 python3 jq git; do
	command -v "$bin" >/dev/null || die "$bin is not installed"
done
[ -f "$PROFILARR_DATA/profilarr.db" ] || die "no Profilarr database at $PROFILARR_DATA/profilarr.db"

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

# 1. Consistent read-only snapshot of Profilarr's database.
sqlite3 "file:$PROFILARR_DATA/profilarr.db?mode=ro" ".backup '$TMP/profilarr.db'"

# 2. Find the Profilarr database instance linked to the upstream repo.
up_norm="${UPSTREAM_URL%/}"
up_norm="${up_norm%.git}"
instance="$(sqlite3 -separator $'\t' "$TMP/profilarr.db" \
	"SELECT id, uuid FROM database_instances
	 WHERE rtrim(replace(repository_url, '.git', ''), '/') = '${up_norm//\'/\'\'}'
	 ORDER BY id LIMIT 1;")"
[ -n "$instance" ] || die "Profilarr has no database linked to $UPSTREAM_URL"
db_id="${instance%%$'\t'*}"
db_uuid="${instance##*$'\t'}"
clone="$PROFILARR_DATA/databases/$db_uuid"
[ -f "$clone/pcd.json" ] || die "Profilarr's clone is missing at $clone"
upstream_sha="$(git -c safe.directory="$clone" -C "$clone" rev-parse --short=8 HEAD)"
log "Profilarr database #$db_id ($up_norm @ $upstream_sha)"

# 3. Stage upstream ops + personal changes, and verify they all apply.
mkdir -p "$TMP/ops"
user_count="$(python3 -I - "$TMP/profilarr.db" "$db_id" "$clone" "$TMP/ops" <<'PY'
import glob, os, re, sqlite3, sys

snap, db_id, clone, out = sys.argv[1], int(sys.argv[2]), sys.argv[3], sys.argv[4]

def seq(path):
    m = re.match(r"(\d+)\.", os.path.basename(path))
    if not m:
        sys.exit(f"unexpected op file name: {path}")
    return int(m.group(1))

# Ether refuses any PRAGMA (and a few other keywords) in database ops and
# always applies them with foreign keys ON. Upstream wraps its snapshot in
# "PRAGMA foreign_keys = OFF/ON", so drop those lines; the replay below
# proves the snapshot still applies with foreign keys enforced.
FK_PRAGMA = re.compile(r"(?im)^\s*PRAGMA\s+foreign_keys\s*=\s*\w+\s*;[ \t]*\r?$\n?")
ETHER_UNSAFE = re.compile(
    r"(?i)\b(ATTACH|DETACH|PRAGMA|VACUUM|VIRTUAL|load_extension|readfile|writefile|fts3_tokenizer)\b"
)

def strip_strings_and_comments(s):
    # Same rules as Ether's stripSQLStringsAndComments.
    out, i, quoted = [], 0, False
    while i < len(s):
        c = s[i]
        if quoted:
            if c == "'":
                if s[i + 1:i + 2] == "'":
                    i += 2
                    continue
                quoted = False
            i += 1
            continue
        if c == "'":
            quoted = True
            out.append(" ")
            i += 1
            continue
        if c == "-" and s[i + 1:i + 2] == "-":
            while i < len(s) and s[i] != "\n":
                i += 1
            out.append("\n")
            continue
        out.append(c)
        i += 1
    return "".join(out)

def check_ether_safe(name, text):
    found = sorted({m.upper() for m in ETHER_UNSAFE.findall(strip_strings_and_comments(text))})
    if found:
        sys.exit(f"{name} uses SQL Ether refuses: {', '.join(found)}")

upstream_src = sorted(glob.glob(os.path.join(clone, "ops", "*.sql")), key=seq)
if not upstream_src:
    sys.exit("upstream clone has no ops/*.sql files")
upstream = []
for f in upstream_src:
    text = FK_PRAGMA.sub("", open(f).read())
    check_ether_safe(os.path.basename(f), text)
    dest = os.path.join(out, os.path.basename(f))
    with open(dest, "w") as fh:
        fh.write(text)
    upstream.append(dest)

src = sqlite3.connect(f"file:{snap}?mode=ro", uri=True)
rows = src.execute(
    "SELECT id, sql, coalesce(json_extract(metadata, '$.title'), '') FROM pcd_ops"
    " WHERE database_id = ? AND origin = 'user' AND state = 'published' ORDER BY id",
    (db_id,),
).fetchall()

user_file = os.path.join(out, f"{seq(upstream[-1]) + 1}.profilarr-user-changes.sql")
with open(user_file, "w") as fh:
    fh.write("-- Personal changes exported from Profilarr (user layer) by scripts/sync.sh.\n")
    fh.write("-- Do not edit by hand: make changes in Profilarr and run the sync again.\n")
    for op_id, sql, title in rows:
        title = " ".join(title.split())
        sql = sql.strip()
        if not sql.endswith(";"):
            sql += ";"
        fh.write(f"\n-- op {op_id}: {title}\n{sql}\n")

check_ether_safe(os.path.basename(user_file), open(user_file).read())

# Replay schema + every staged op in order with foreign keys ON, as Ether does.
db = sqlite3.connect(":memory:")
db.execute("PRAGMA foreign_keys = ON")
schema = sorted(glob.glob(os.path.join(clone, "deps", "schema", "ops", "*.sql")), key=seq)
if not schema:
    sys.exit("upstream clone has no deps/schema/ops/*.sql files")
for f in schema + upstream:
    try:
        db.executescript(open(f).read())
    except sqlite3.Error as e:
        sys.exit(f"upstream op {os.path.basename(f)} failed: {e}")
no_effect = []
for op_id, sql, title in rows:
    before = db.total_changes
    try:
        db.executescript(sql)
    except sqlite3.Error as e:
        sys.exit(f"personal change op {op_id} ({title}) failed: {e}")
    if db.total_changes == before:
        no_effect.append(f"{op_id} ({title})")
violations = db.execute("PRAGMA foreign_key_check").fetchall()
if violations:
    sys.exit(f"foreign key violations after replay: {violations[:5]}")
for item in no_effect:
    print(f"warning: personal change op {item} had no effect", file=sys.stderr)
print(len(rows))
PY
)"
log "Verified: upstream ops + $user_count personal changes apply cleanly"

# 4. pcd.json: upstream manifest, renamed to this repo.
jq --arg repo "$REPO_URL" --arg up "$up_norm" --arg sha "$upstream_sha" --argjson n "$user_count" '
	(.name // "upstream") as $upstream_name
	| .name = "zaylman Profilarr Dictionary"
	| .description = "Personal Profilarr database: \($upstream_name) plus my own Profilarr changes."
	| .repository = $repo
	| .links = { homepage: $repo, issues: ($repo + "/issues") }
	| .personal = { upstream: $up, upstream_commit: $sha, personal_changes: $n }
' "$clone/pcd.json" > "$TMP/pcd.json"

if [ "$DRY_RUN" = 1 ]; then
	log "DRY_RUN: built in $TMP, nothing written"
	ls -l "$TMP/ops" "$TMP/pcd.json"
	exit 0
fi

# 5. Replace the repo's generated files.
mkdir -p "$REPO_DIR/ops"
rm -f "$REPO_DIR"/ops/*.sql
cp "$TMP"/ops/*.sql "$REPO_DIR/ops/"
cp "$TMP/pcd.json" "$REPO_DIR/pcd.json"

cd "$REPO_DIR"
git add -A ops pcd.json
if git diff --cached --quiet; then
	log "No changes"
else
	git commit -q -m "sync: upstream $upstream_sha + $user_count personal changes"
	log "Committed $(git rev-parse --short HEAD)"
fi

# 6. Push whenever the branch is ahead of GitHub (also retries an earlier failed push).
[ "$NO_PUSH" = 1 ] && { log "NO_PUSH: not pushing"; exit 0; }
[ -f "$CRED_FILE" ] || die "no credentials at $CRED_FILE (see README)"
git fetch -q origin 2>/dev/null || true
if git rev-parse -q --verify origin/main >/dev/null && [ -z "$(git rev-list origin/main..HEAD)" ]; then
	log "GitHub is up to date"
	exit 0
fi
git -c credential.helper= -c credential.helper="store --file=$CRED_FILE" push -q origin HEAD:main
log "Pushed to $REPO_URL"
