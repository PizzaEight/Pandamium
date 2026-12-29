# fail if already patched
execute store result score <entry_data_version_incremented> variable run data get storage pandamium.db.players:io selected.entry.version
scoreboard players add <entry_data_version_incremented> variable 1
execute if score <entry_data_version_incremented> variable > <db.players.latest_data_version> global run return 0
# do patch
execute if score <entry_data_version_incremented> variable < <db.players.latest_data_version> global run function pandamium:impl/database/players/patch/legacy_versions
# version 10 (home-name migration) runs unconditionally with the plain-call pattern:
# 'execute run function X with storage' does not work, but version_10/main takes no
# macro args (it operates on the selected entry in io), so a guarded plain call works
execute if score <entry_data_version_incremented> variable <= <db.players.latest_data_version> global run function pandamium:impl/database/players/patch/versions/version_10/main
# resolve as patched and save without deselecting
execute store result storage pandamium.db.players:io selected.entry.version int 1 run scoreboard players get <db.players.latest_data_version> global
function pandamium:impl/database/players/save/replace_from_selected with storage pandamium.db.players:io selected
return 1
