-- Personal changes exported from Profilarr (user layer) by scripts/sync.sh.
-- Do not edit by hand: make changes in Profilarr and run the sync again.

-- op 190: Update delay profile "Sonarr"
update "delay_profiles" set "preferred_protocol" = 'prefer_usenet' where "name" = 'Sonarr' and "preferred_protocol" = 'prefer_torrent';

-- op 191: Update delay profile "Sonarr"
update "delay_profiles" set "usenet_delay" = 60 where "name" = 'Sonarr' and "usenet_delay" = 360;

-- op 192: Update delay profile "Sonarr"
update "delay_profiles" set "torrent_delay" = 60 where "name" = 'Sonarr' and "torrent_delay" = 360;

-- op 193: Update minimum score for quality profile "Anime 1080p"
update "quality_profiles" set "minimum_custom_format_score" = 25000 where "name" = 'Anime 1080p' and "minimum_custom_format_score" = 0;

-- op 194: Update upgrade-until score for quality profile "Anime 1080p"
update "quality_profiles" set "upgrade_until_score" = 25000 where "name" = 'Anime 1080p' and "upgrade_until_score" = 10000;

-- op 195: Update radarr score for "Anime Dual Audio" on "Anime 1080p"
UPDATE quality_profile_custom_formats
SET score = 25000
WHERE quality_profile_name = 'Anime 1080p'
  AND custom_format_name = 'Anime Dual Audio'
  AND arr_type = 'radarr'
  AND score = 1000;

-- op 196: Update sonarr score for "Anime Dual Audio" on "Anime 1080p"
UPDATE quality_profile_custom_formats
SET score = 25000
WHERE quality_profile_name = 'Anime 1080p'
  AND custom_format_name = 'Anime Dual Audio'
  AND arr_type = 'sonarr'
  AND score = 1000;

-- op 197: Update qualities on quality profile "Anime 1080p"
UPDATE quality_profile_qualities
SET enabled = 1
WHERE quality_profile_name = 'Anime 1080p'
  AND quality_name = 'Remux-1080p'
  AND quality_group_name IS NULL
  AND position = 15
  AND enabled = 0
  AND upgrade_until = 0;

-- op 198: Create delay profile "Jonsbonas"
insert into "delay_profiles" ("name", "preferred_protocol", "usenet_delay", "torrent_delay", "bypass_if_highest_quality", "bypass_if_above_custom_format_score", "minimum_custom_format_score") values ('Jonsbonas', 'prefer_usenet', 0, 0, 0, 0, NULL);

-- op 203: Update minimum score for quality profile "Anime 1080p"
update "quality_profiles" set "minimum_custom_format_score" = 1400 where "name" = 'Anime 1080p' and "minimum_custom_format_score" = 25000;

-- op 204: Update minimum score for quality profile "Anime 1080p"
update "quality_profiles" set "minimum_custom_format_score" = 1000 where "name" = 'Anime 1080p' and "minimum_custom_format_score" = 1400;

-- op 205: Create quality profile "Anime Dubbed"
insert into "quality_profiles" ("name", "description", "upgrades_allowed", "minimum_custom_format_score", "upgrade_until_score", "upgrade_score_increment") values ('Anime Dubbed', 'Based on the TRaSH Guides Anime Profile, focusing on media that has Dual Audio.
- This profile will grab between a SDTV - 1080p Bluray file.
- You will be preferring Dual Audio media (ie including English along with original language). If you''d prefer to **only** have the original language (Japanese), remove the Dual Audio format and set your language preference in this profile.
- Dual Audio releases are always preferred.', 1, 0, 0, 1);

insert into "tags" ("name") values ('Anime') on conflict ("name") do nothing;

INSERT INTO quality_profile_tags (quality_profile_name, tag_name) VALUES ('Anime Dubbed', 'Anime');

insert into "tags" ("name") values ('Radarr') on conflict ("name") do nothing;

INSERT INTO quality_profile_tags (quality_profile_name, tag_name) VALUES ('Anime Dubbed', 'Radarr');

insert into "tags" ("name") values ('Sonarr') on conflict ("name") do nothing;

INSERT INTO quality_profile_tags (quality_profile_name, tag_name) VALUES ('Anime Dubbed', 'Sonarr');

insert into "tags" ("name") values ('TRaSH') on conflict ("name") do nothing;

INSERT INTO quality_profile_tags (quality_profile_name, tag_name) VALUES ('Anime Dubbed', 'TRaSH');

INSERT INTO quality_groups (quality_profile_name, name) VALUES ('Anime Dubbed', '1080p');

INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Anime Dubbed', '1080p', 'HDTV-1080p', 0);

INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Anime Dubbed', '1080p', 'WEBDL-1080p', 1);

INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Anime Dubbed', '1080p', 'WEBRip-1080p', 2);

INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Anime Dubbed', '1080p', 'Bluray-1080p', 3);

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until) VALUES ('Anime Dubbed', NULL, '1080p', 0, 1, 1);

INSERT INTO quality_groups (quality_profile_name, name) VALUES ('Anime Dubbed', '720p');

INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Anime Dubbed', '720p', 'HDTV-720p', 0);

INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Anime Dubbed', '720p', 'WEBDL-720p', 1);

INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Anime Dubbed', '720p', 'WEBRip-720p', 2);

INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Anime Dubbed', '720p', 'Bluray-720p', 3);

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until) VALUES ('Anime Dubbed', NULL, '720p', 1, 1, 0);

INSERT INTO quality_groups (quality_profile_name, name) VALUES ('Anime Dubbed', '480p');

INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Anime Dubbed', '480p', 'WEBDL-480p', 0);

INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Anime Dubbed', '480p', 'WEBRip-480p', 1);

INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Anime Dubbed', '480p', 'Bluray-480p', 2);

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until) VALUES ('Anime Dubbed', NULL, '480p', 2, 1, 0);

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until) VALUES ('Anime Dubbed', 'DVD', NULL, 3, 1, 0);

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until) VALUES ('Anime Dubbed', 'SDTV', NULL, 4, 1, 0);

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until) VALUES ('Anime Dubbed', 'Bluray-2160p', NULL, 5, 0, 0);

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until) VALUES ('Anime Dubbed', 'Bluray-576p', NULL, 6, 0, 0);

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until) VALUES ('Anime Dubbed', 'BR-DISK', NULL, 7, 0, 0);

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until) VALUES ('Anime Dubbed', 'CAM', NULL, 8, 0, 0);

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until) VALUES ('Anime Dubbed', 'DVD-R', NULL, 9, 0, 0);

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until) VALUES ('Anime Dubbed', 'DVDSCR', NULL, 10, 0, 0);

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until) VALUES ('Anime Dubbed', 'HDTV-2160p', NULL, 11, 0, 0);

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until) VALUES ('Anime Dubbed', 'HDTV-480p', NULL, 12, 0, 0);

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until) VALUES ('Anime Dubbed', 'Raw-HD', NULL, 13, 0, 0);

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until) VALUES ('Anime Dubbed', 'REGIONAL', NULL, 14, 0, 0);

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until) VALUES ('Anime Dubbed', 'Remux-1080p', NULL, 15, 1, 0);

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until) VALUES ('Anime Dubbed', 'Remux-2160p', NULL, 16, 0, 0);

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until) VALUES ('Anime Dubbed', 'TELECINE', NULL, 17, 0, 0);

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until) VALUES ('Anime Dubbed', 'TELESYNC', NULL, 18, 0, 0);

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until) VALUES ('Anime Dubbed', 'Unknown', NULL, 19, 0, 0);

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until) VALUES ('Anime Dubbed', 'WEBDL-2160p', NULL, 20, 0, 0);

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until) VALUES ('Anime Dubbed', 'WEBRip-2160p', NULL, 21, 0, 0);

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until) VALUES ('Anime Dubbed', 'WORKPRINT', NULL, 22, 0, 0);

INSERT INTO quality_profile_languages (quality_profile_name, language_name, type) VALUES ('Anime Dubbed', 'Original', 'simple');

-- op 206: Update minimum score for quality profile "Anime Dubbed"
update "quality_profiles" set "minimum_custom_format_score" = 1000 where "name" = 'Anime Dubbed' and "minimum_custom_format_score" = 0;

-- op 207: Update upgrade-until score for quality profile "Anime Dubbed"
update "quality_profiles" set "upgrade_until_score" = 25000 where "name" = 'Anime Dubbed' and "upgrade_until_score" = 0;

-- op 208: Add radarr score for "ABEMA" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'ABEMA', 'radarr', 1
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'ABEMA'
    AND arr_type = 'radarr'
);

-- op 209: Add sonarr score for "ABEMA" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'ABEMA', 'sonarr', 1
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'ABEMA'
    AND arr_type = 'sonarr'
);

-- op 210: Add radarr score for "ADN" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'ADN', 'radarr', 1
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'ADN'
    AND arr_type = 'radarr'
);

-- op 211: Add sonarr score for "ADN" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'ADN', 'sonarr', 1
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'ADN'
    AND arr_type = 'sonarr'
);

-- op 212: Add radarr score for "AMZN [Dumpstarr]" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'AMZN [Dumpstarr]', 'radarr', 3
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'AMZN [Dumpstarr]'
    AND arr_type = 'radarr'
);

-- op 213: Add sonarr score for "AMZN [Dumpstarr]" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'AMZN [Dumpstarr]', 'sonarr', 3
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'AMZN [Dumpstarr]'
    AND arr_type = 'sonarr'
);

-- op 214: Add all score for "AV1 [Dumpstarr]" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'AV1 [Dumpstarr]', 'all', -10000
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'AV1 [Dumpstarr]'
    AND arr_type = 'all'
);

-- op 215: Add all score for "Accessibility" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'Accessibility', 'all', -10000
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'Accessibility'
    AND arr_type = 'all'
);

-- op 216: Add radarr score for "Anime BD Tier 01" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'Anime BD Tier 01', 'radarr', 800
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'Anime BD Tier 01'
    AND arr_type = 'radarr'
);

-- op 217: Add sonarr score for "Anime BD Tier 01" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'Anime BD Tier 01', 'sonarr', 800
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'Anime BD Tier 01'
    AND arr_type = 'sonarr'
);

-- op 218: Add radarr score for "Anime BD Tier 02" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'Anime BD Tier 02', 'radarr', 700
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'Anime BD Tier 02'
    AND arr_type = 'radarr'
);

-- op 219: Add sonarr score for "Anime BD Tier 02" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'Anime BD Tier 02', 'sonarr', 700
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'Anime BD Tier 02'
    AND arr_type = 'sonarr'
);

-- op 220: Add radarr score for "Anime BD Tier 03" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'Anime BD Tier 03', 'radarr', 600
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'Anime BD Tier 03'
    AND arr_type = 'radarr'
);

-- op 221: Add sonarr score for "Anime BD Tier 03" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'Anime BD Tier 03', 'sonarr', 600
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'Anime BD Tier 03'
    AND arr_type = 'sonarr'
);

-- op 222: Add radarr score for "Anime BD Tier 04" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'Anime BD Tier 04', 'radarr', 500
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'Anime BD Tier 04'
    AND arr_type = 'radarr'
);

-- op 223: Add sonarr score for "Anime BD Tier 04" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'Anime BD Tier 04', 'sonarr', 500
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'Anime BD Tier 04'
    AND arr_type = 'sonarr'
);

-- op 224: Add radarr score for "Anime BD Tier 05" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'Anime BD Tier 05', 'radarr', 400
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'Anime BD Tier 05'
    AND arr_type = 'radarr'
);

-- op 225: Add sonarr score for "Anime BD Tier 05" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'Anime BD Tier 05', 'sonarr', 400
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'Anime BD Tier 05'
    AND arr_type = 'sonarr'
);

-- op 226: Add radarr score for "Anime BD Tier 06" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'Anime BD Tier 06', 'radarr', 300
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'Anime BD Tier 06'
    AND arr_type = 'radarr'
);

-- op 227: Add sonarr score for "Anime BD Tier 06" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'Anime BD Tier 06', 'sonarr', 300
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'Anime BD Tier 06'
    AND arr_type = 'sonarr'
);

-- op 228: Add radarr score for "Anime BD Tier 07" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'Anime BD Tier 07', 'radarr', 200
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'Anime BD Tier 07'
    AND arr_type = 'radarr'
);

-- op 229: Add sonarr score for "Anime BD Tier 07" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'Anime BD Tier 07', 'sonarr', 200
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'Anime BD Tier 07'
    AND arr_type = 'sonarr'
);

-- op 230: Add radarr score for "Anime BD Tier 08" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'Anime BD Tier 08', 'radarr', 100
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'Anime BD Tier 08'
    AND arr_type = 'radarr'
);

-- op 231: Add sonarr score for "Anime BD Tier 08" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'Anime BD Tier 08', 'sonarr', 100
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'Anime BD Tier 08'
    AND arr_type = 'sonarr'
);

-- op 232: Add radarr score for "Anime Baseline Groups" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'Anime Baseline Groups', 'radarr', 100
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'Anime Baseline Groups'
    AND arr_type = 'radarr'
);

-- op 233: Add sonarr score for "Anime Baseline Groups" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'Anime Baseline Groups', 'sonarr', 100
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'Anime Baseline Groups'
    AND arr_type = 'sonarr'
);

-- op 234: Add radarr score for "Anime Dual Audio" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'Anime Dual Audio', 'radarr', 25000
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'Anime Dual Audio'
    AND arr_type = 'radarr'
);

-- op 235: Add sonarr score for "Anime Dual Audio" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'Anime Dual Audio', 'sonarr', 25000
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'Anime Dual Audio'
    AND arr_type = 'sonarr'
);

-- op 236: Add all score for "Anime LQ" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'Anime LQ', 'all', -10000
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'Anime LQ'
    AND arr_type = 'all'
);

-- op 237: Add all score for "Anime Raws" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'Anime Raws', 'all', -10000
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'Anime Raws'
    AND arr_type = 'all'
);

-- op 238: Add radarr score for "Anime WEB Tier 01" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'Anime WEB Tier 01', 'radarr', 1400
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'Anime WEB Tier 01'
    AND arr_type = 'radarr'
);

-- op 239: Add sonarr score for "Anime WEB Tier 01" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'Anime WEB Tier 01', 'sonarr', 1400
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'Anime WEB Tier 01'
    AND arr_type = 'sonarr'
);

-- op 240: Add radarr score for "Anime WEB Tier 02" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'Anime WEB Tier 02', 'radarr', 1300
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'Anime WEB Tier 02'
    AND arr_type = 'radarr'
);

-- op 241: Add sonarr score for "Anime WEB Tier 02" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'Anime WEB Tier 02', 'sonarr', 1300
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'Anime WEB Tier 02'
    AND arr_type = 'sonarr'
);

-- op 242: Add radarr score for "Anime WEB Tier 03" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'Anime WEB Tier 03', 'radarr', 1200
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'Anime WEB Tier 03'
    AND arr_type = 'radarr'
);

-- op 243: Add sonarr score for "Anime WEB Tier 03" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'Anime WEB Tier 03', 'sonarr', 1200
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'Anime WEB Tier 03'
    AND arr_type = 'sonarr'
);

-- op 244: Add radarr score for "Anime WEB Tier 04" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'Anime WEB Tier 04', 'radarr', 1100
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'Anime WEB Tier 04'
    AND arr_type = 'radarr'
);

-- op 245: Add sonarr score for "Anime WEB Tier 04" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'Anime WEB Tier 04', 'sonarr', 1100
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'Anime WEB Tier 04'
    AND arr_type = 'sonarr'
);

-- op 246: Add radarr score for "Anime WEB Tier 05" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'Anime WEB Tier 05', 'radarr', 1000
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'Anime WEB Tier 05'
    AND arr_type = 'radarr'
);

-- op 247: Add sonarr score for "Anime WEB Tier 05" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'Anime WEB Tier 05', 'sonarr', 1000
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'Anime WEB Tier 05'
    AND arr_type = 'sonarr'
);

-- op 248: Add radarr score for "Anime WEB Tier 6" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'Anime WEB Tier 6', 'radarr', 900
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'Anime WEB Tier 6'
    AND arr_type = 'radarr'
);

-- op 249: Add sonarr score for "Anime WEB Tier 6" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'Anime WEB Tier 6', 'sonarr', 900
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'Anime WEB Tier 6'
    AND arr_type = 'sonarr'
);

-- op 250: Add sonarr score for "Bad Multis" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'Bad Multis', 'sonarr', -10000
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'Bad Multis'
    AND arr_type = 'sonarr'
);

-- op 251: Add sonarr score for "Bad Source" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'Bad Source', 'sonarr', -10000
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'Bad Source'
    AND arr_type = 'sonarr'
);

-- op 252: Add radarr score for "CR [Dumpstarr]" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'CR [Dumpstarr]', 'radarr', 6
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'CR [Dumpstarr]'
    AND arr_type = 'radarr'
);

-- op 253: Add sonarr score for "CR [Dumpstarr]" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'CR [Dumpstarr]', 'sonarr', 6
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'CR [Dumpstarr]'
    AND arr_type = 'sonarr'
);

-- op 254: Add radarr score for "DSNP [Dumpstarr]" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'DSNP [Dumpstarr]', 'radarr', 5
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'DSNP [Dumpstarr]'
    AND arr_type = 'radarr'
);

-- op 255: Add sonarr score for "DSNP [Dumpstarr]" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'DSNP [Dumpstarr]', 'sonarr', 5
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'DSNP [Dumpstarr]'
    AND arr_type = 'sonarr'
);

-- op 256: Add all score for "Dubs Only" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'Dubs Only', 'all', -10000
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'Dubs Only'
    AND arr_type = 'all'
);

-- op 257: Add radarr score for "Dumpstarr LQ Groups" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'Dumpstarr LQ Groups', 'radarr', -10000
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'Dumpstarr LQ Groups'
    AND arr_type = 'radarr'
);

-- op 258: Add sonarr score for "Dumpstarr LQ Groups" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'Dumpstarr LQ Groups', 'sonarr', -10000
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'Dumpstarr LQ Groups'
    AND arr_type = 'sonarr'
);

-- op 259: Add radarr score for "Dumpstarr LQ Title" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'Dumpstarr LQ Title', 'radarr', -10000
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'Dumpstarr LQ Title'
    AND arr_type = 'radarr'
);

-- op 260: Add sonarr score for "Dumpstarr LQ Title" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'Dumpstarr LQ Title', 'sonarr', -10000
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'Dumpstarr LQ Title'
    AND arr_type = 'sonarr'
);

-- op 261: Add radarr score for "FUNI" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'FUNI', 'radarr', 2
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'FUNI'
    AND arr_type = 'radarr'
);

-- op 262: Add sonarr score for "FUNI" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'FUNI', 'sonarr', 2
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'FUNI'
    AND arr_type = 'sonarr'
);

-- op 263: Add all score for "Multi-Audio" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'Multi-Audio', 'all', 101
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'Multi-Audio'
    AND arr_type = 'all'
);

-- op 264: Add all score for "Multi-Sub" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'Multi-Sub', 'all', 101
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'Multi-Sub'
    AND arr_type = 'all'
);

-- op 265: Add radarr score for "NF [Dumpstarr]" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'NF [Dumpstarr]', 'radarr', 4
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'NF [Dumpstarr]'
    AND arr_type = 'radarr'
);

-- op 266: Add sonarr score for "NF [Dumpstarr]" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'NF [Dumpstarr]', 'sonarr', 4
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'NF [Dumpstarr]'
    AND arr_type = 'sonarr'
);

-- op 269: Add all score for "Uncensored" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'Uncensored', 'all', 101
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'Uncensored'
    AND arr_type = 'all'
);

-- op 270: Add all score for "VOSTFR" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'VOSTFR', 'all', -10000
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'VOSTFR'
    AND arr_type = 'all'
);

-- op 271: Add radarr score for "VRV" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'VRV', 'radarr', 3
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'VRV'
    AND arr_type = 'radarr'
);

-- op 272: Add sonarr score for "VRV" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'VRV', 'sonarr', 3
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'VRV'
    AND arr_type = 'sonarr'
);

-- op 273: Add all score for "v0" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'v0', 'all', -51
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'v0'
    AND arr_type = 'all'
);

-- op 274: Add all score for "v1" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'v1', 'all', 1
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'v1'
    AND arr_type = 'all'
);

-- op 275: Add all score for "v2" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'v2', 'all', 2
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'v2'
    AND arr_type = 'all'
);

-- op 276: Add all score for "v3" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'v3', 'all', 3
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'v3'
    AND arr_type = 'all'
);

-- op 277: Add all score for "v4" on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'v4', 'all', 4
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'v4'
    AND arr_type = 'all'
);

-- op 278: Expand shared score for "Dubs Only" to radarr on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'Dubs Only', 'radarr', -10000
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'Dubs Only'
    AND arr_type = 'radarr'
);

-- op 279: Expand shared score for "Dubs Only" to sonarr on "Anime Dubbed"
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Anime Dubbed', 'Dubs Only', 'sonarr', -10000
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Anime Dubbed'
    AND custom_format_name = 'Dubs Only'
    AND arr_type = 'sonarr'
);

-- op 280: Remove shared score for "Dubs Only" on "Anime Dubbed"
DELETE FROM quality_profile_custom_formats
WHERE quality_profile_name = 'Anime Dubbed'
  AND custom_format_name = 'Dubs Only'
  AND arr_type = 'all'
  AND score = -10000;

-- op 281: Update minimum score for quality profile "Anime Dubbed"
update "quality_profiles" set "minimum_custom_format_score" = 20000 where "name" = 'Anime Dubbed' and "minimum_custom_format_score" = 1000;

-- op 282: Update radarr score for "Dubs Only" on "Anime Dubbed"
UPDATE quality_profile_custom_formats
SET score = 20000
WHERE quality_profile_name = 'Anime Dubbed'
  AND custom_format_name = 'Dubs Only'
  AND arr_type = 'radarr'
  AND score = -10000;

-- op 283: Update sonarr score for "Dubs Only" on "Anime Dubbed"
UPDATE quality_profile_custom_formats
SET score = 20000
WHERE quality_profile_name = 'Anime Dubbed'
  AND custom_format_name = 'Dubs Only'
  AND arr_type = 'sonarr'
  AND score = -10000;

-- op 284: Update minimum score for quality profile "Anime 1080p"
update "quality_profiles" set "minimum_custom_format_score" = 0 where "name" = 'Anime 1080p' and "minimum_custom_format_score" = 1000;

-- op 285: Update qualities on quality profile "Movies 2160p HQ"
DELETE FROM quality_profile_qualities
WHERE quality_profile_name = 'Movies 2160p HQ'
  AND quality_name = 'Bluray-720p'
  AND quality_group_name IS NULL
  AND position = 2
  AND enabled = 0
  AND upgrade_until = 0;

DELETE FROM quality_profile_qualities
WHERE quality_profile_name = 'Movies 2160p HQ'
  AND quality_name = 'WEBDL-720p'
  AND quality_group_name IS NULL
  AND position = 3
  AND enabled = 0
  AND upgrade_until = 0;

DELETE FROM quality_profile_qualities
WHERE quality_profile_name = 'Movies 2160p HQ'
  AND quality_name = 'WEBRip-720p'
  AND quality_group_name IS NULL
  AND position = 4
  AND enabled = 0
  AND upgrade_until = 0;

DELETE FROM quality_profile_qualities
WHERE quality_profile_name = 'Movies 2160p HQ'
  AND quality_name = 'Bluray-480p'
  AND quality_group_name IS NULL
  AND position = 5
  AND enabled = 0
  AND upgrade_until = 0;

DELETE FROM quality_profile_qualities
WHERE quality_profile_name = 'Movies 2160p HQ'
  AND quality_name = 'DVD'
  AND quality_group_name IS NULL
  AND position = 9
  AND enabled = 0
  AND upgrade_until = 0;

DELETE FROM quality_profile_qualities
WHERE quality_profile_name = 'Movies 2160p HQ'
  AND quality_name = 'WEBDL-480p'
  AND quality_group_name IS NULL
  AND position = 24
  AND enabled = 0
  AND upgrade_until = 0;

DELETE FROM quality_profile_qualities
WHERE quality_profile_name = 'Movies 2160p HQ'
  AND quality_name = 'WEBRip-480p'
  AND quality_group_name IS NULL
  AND position = 25
  AND enabled = 0
  AND upgrade_until = 0;

INSERT INTO quality_groups (quality_profile_name, name)
SELECT 'Movies 2160p HQ', '720p'
WHERE NOT EXISTS (
  SELECT 1 FROM quality_groups
  WHERE quality_profile_name = 'Movies 2160p HQ'
    AND name = '720p'
);

INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position)
SELECT 'Movies 2160p HQ', '720p', 'Bluray-720p', 0
WHERE NOT EXISTS (
  SELECT 1 FROM quality_group_members
  WHERE quality_profile_name = 'Movies 2160p HQ'
    AND quality_group_name = '720p'
    AND quality_name = 'Bluray-720p'
);

INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position)
SELECT 'Movies 2160p HQ', '720p', 'WEBDL-720p', 1
WHERE NOT EXISTS (
  SELECT 1 FROM quality_group_members
  WHERE quality_profile_name = 'Movies 2160p HQ'
    AND quality_group_name = '720p'
    AND quality_name = 'WEBDL-720p'
);

INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position)
SELECT 'Movies 2160p HQ', '720p', 'WEBRip-720p', 2
WHERE NOT EXISTS (
  SELECT 1 FROM quality_group_members
  WHERE quality_profile_name = 'Movies 2160p HQ'
    AND quality_group_name = '720p'
    AND quality_name = 'WEBRip-720p'
);

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until)
SELECT 'Movies 2160p HQ', NULL, '720p', 2, 1, 0
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_qualities
  WHERE quality_profile_name = 'Movies 2160p HQ'
    AND quality_name IS NULL
    AND quality_group_name = '720p'
);

INSERT INTO quality_groups (quality_profile_name, name)
SELECT 'Movies 2160p HQ', '480p'
WHERE NOT EXISTS (
  SELECT 1 FROM quality_groups
  WHERE quality_profile_name = 'Movies 2160p HQ'
    AND name = '480p'
);

INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position)
SELECT 'Movies 2160p HQ', '480p', 'Bluray-480p', 0
WHERE NOT EXISTS (
  SELECT 1 FROM quality_group_members
  WHERE quality_profile_name = 'Movies 2160p HQ'
    AND quality_group_name = '480p'
    AND quality_name = 'Bluray-480p'
);

INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position)
SELECT 'Movies 2160p HQ', '480p', 'DVD', 1
WHERE NOT EXISTS (
  SELECT 1 FROM quality_group_members
  WHERE quality_profile_name = 'Movies 2160p HQ'
    AND quality_group_name = '480p'
    AND quality_name = 'DVD'
);

INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position)
SELECT 'Movies 2160p HQ', '480p', 'WEBDL-480p', 2
WHERE NOT EXISTS (
  SELECT 1 FROM quality_group_members
  WHERE quality_profile_name = 'Movies 2160p HQ'
    AND quality_group_name = '480p'
    AND quality_name = 'WEBDL-480p'
);

INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position)
SELECT 'Movies 2160p HQ', '480p', 'WEBRip-480p', 3
WHERE NOT EXISTS (
  SELECT 1 FROM quality_group_members
  WHERE quality_profile_name = 'Movies 2160p HQ'
    AND quality_group_name = '480p'
    AND quality_name = 'WEBRip-480p'
);

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until)
SELECT 'Movies 2160p HQ', NULL, '480p', 3, 1, 0
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_qualities
  WHERE quality_profile_name = 'Movies 2160p HQ'
    AND quality_name IS NULL
    AND quality_group_name = '480p'
);

UPDATE quality_profile_qualities
SET position = 4
WHERE quality_profile_name = 'Movies 2160p HQ'
  AND quality_name = 'Bluray-576p'
  AND quality_group_name IS NULL
  AND position = 6
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 5
WHERE quality_profile_name = 'Movies 2160p HQ'
  AND quality_name = 'BR-DISK'
  AND quality_group_name IS NULL
  AND position = 7
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 6
WHERE quality_profile_name = 'Movies 2160p HQ'
  AND quality_name = 'CAM'
  AND quality_group_name IS NULL
  AND position = 8
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 7
WHERE quality_profile_name = 'Movies 2160p HQ'
  AND quality_name = 'DVD-R'
  AND quality_group_name IS NULL
  AND position = 10
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 8
WHERE quality_profile_name = 'Movies 2160p HQ'
  AND quality_name = 'DVDSCR'
  AND quality_group_name IS NULL
  AND position = 11
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 9
WHERE quality_profile_name = 'Movies 2160p HQ'
  AND quality_name = 'HDTV-1080p'
  AND quality_group_name IS NULL
  AND position = 12
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 10
WHERE quality_profile_name = 'Movies 2160p HQ'
  AND quality_name = 'HDTV-2160p'
  AND quality_group_name IS NULL
  AND position = 13
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 11
WHERE quality_profile_name = 'Movies 2160p HQ'
  AND quality_name = 'HDTV-480p'
  AND quality_group_name IS NULL
  AND position = 14
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 12
WHERE quality_profile_name = 'Movies 2160p HQ'
  AND quality_name = 'HDTV-720p'
  AND quality_group_name IS NULL
  AND position = 15
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 13
WHERE quality_profile_name = 'Movies 2160p HQ'
  AND quality_name = 'Raw-HD'
  AND quality_group_name IS NULL
  AND position = 16
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 14
WHERE quality_profile_name = 'Movies 2160p HQ'
  AND quality_name = 'REGIONAL'
  AND quality_group_name IS NULL
  AND position = 17
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 15
WHERE quality_profile_name = 'Movies 2160p HQ'
  AND quality_name = 'Remux-1080p'
  AND quality_group_name IS NULL
  AND position = 18
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 16
WHERE quality_profile_name = 'Movies 2160p HQ'
  AND quality_name = 'Remux-2160p'
  AND quality_group_name IS NULL
  AND position = 19
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 17
WHERE quality_profile_name = 'Movies 2160p HQ'
  AND quality_name = 'SDTV'
  AND quality_group_name IS NULL
  AND position = 20
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 18
WHERE quality_profile_name = 'Movies 2160p HQ'
  AND quality_name = 'TELECINE'
  AND quality_group_name IS NULL
  AND position = 21
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 19
WHERE quality_profile_name = 'Movies 2160p HQ'
  AND quality_name = 'TELESYNC'
  AND quality_group_name IS NULL
  AND position = 22
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 20
WHERE quality_profile_name = 'Movies 2160p HQ'
  AND quality_name = 'Unknown'
  AND quality_group_name IS NULL
  AND position = 23
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 21
WHERE quality_profile_name = 'Movies 2160p HQ'
  AND quality_name = 'WORKPRINT'
  AND quality_group_name IS NULL
  AND position = 26
  AND enabled = 0
  AND upgrade_until = 0;

-- op 286: Update minimum score for quality profile "Movies 2160p HQ"
update "quality_profiles" set "minimum_custom_format_score" = 0 where "name" = 'Movies 2160p HQ' and "minimum_custom_format_score" = 500;
