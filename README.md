# Profilarr Dictionary (personal)

A Profilarr v2 database (PCD) for my own setup: the
[serversathome combined database](https://github.com/serversathome/profilarr)
(Dictionarry + Dumpstarr) plus the personal changes I make in Profilarr.

I keep editing profiles in **Profilarr** as usual. `scripts/sync.sh` exports
those changes into this repo, so tools that read Profilarr databases (like
Ether) get the same profiles Sonarr and Radarr get.

## Layout

| File | What it is |
|---|---|
| `pcd.json` | Database manifest (upstream's, renamed to this repo) |
| `ops/0.merged-snapshot.sql` (and any other upstream ops) | Upstream data, copied from Profilarr's local clone |
| `ops/<next>.profilarr-user-changes.sql` | My personal Profilarr changes. Generated: don't edit by hand |
| `scripts/sync.sh` | Rebuilds the files above, verifies they apply, commits and pushes |

## How the sync works

1. Takes a read-only snapshot of Profilarr's database (`/mnt/user/appdata/Profilarr/data/profilarr.db`).
   Profilarr itself is never changed.
2. Copies the upstream ops from Profilarr's clone of serversathome/profilarr.
3. Exports my published "user" changes in the same order Profilarr applies them.
4. Replays schema + upstream + my changes in memory and stops if anything fails.
5. Commits only if something changed, then pushes.

Runs on a schedule from the Unraid User Scripts plugin:

```sh
bash /mnt/user/repos/profilarr-dictionary/scripts/sync.sh
```

Push credentials live in `/mnt/user/appdata/profilarr-dictionary-sync/git-credentials`
(root-only, git "store" format: `https://zaylman:<token>@github.com`).

## Using it in Ether

Releases › Profiles › Add profile › Import a preset quality profile › Profilarr,
add a custom Profilarr database:

- Repo: `https://github.com/zaylman/profilarr-dictionary`
- Branch: `main`

Then turn on **Keep imported profiles in sync**.

## Credits

Upstream data from [Dictionarry-Hub](https://github.com/Dictionarry-Hub/database),
[Dumpstarr](https://github.com/Dumpstarr/Database) and
[serversathome](https://github.com/serversathome/profilarr) (MIT).
