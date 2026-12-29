# arguments: home_slot
#
# Migrates a single legacy home name into the new wrapper format:
#   plain string  "Test Name"        ->  ["",[{text:"Test Name"}]]
#   rich text component              ->  ["",[{<original component, verbatim>}]]
#
# Everything is done with NBT operations (no command-text interpolation), so
# names containing quotes, backslashes or other SNBT-special characters are
# preserved without any escaping issues.

# NOTE: No scoreboard players set needed. The home_slot is used directly in
# NBT paths below. This function follows the same pattern as version_4's
# update_home.mcfunction — direct data modification, no scoreboard variables.

# already in the new wrapper format? leave it alone
execute if data storage pandamium.db.players:io selected.entry.data.homes.$(home_slot).name[1] run return 0

# remember the legacy name (plain string or rich text component)
$data modify storage pandamium:temp homes_migration.old_name set from storage pandamium.db.players:io selected.entry.data.homes.$(home_slot).name

# assume a plain string and try to store it as a text component's text.
# this only succeeds when old_name is actually a string; for a component it fails.
data modify storage pandamium:temp homes_migration.wrapper set value ["",[{text:""}]]
execute store success score <homes_migration.is_string> variable run data modify storage pandamium:temp homes_migration.wrapper[1][0].text set string storage pandamium:temp homes_migration.old_name

# plain string case: wrapper is now ["",[{text:"<legacy name>"}]]
$execute if score <homes_migration.is_string> variable matches 1 run data modify storage pandamium.db.players:io selected.entry.data.homes.$(home_slot).name set from storage pandamium:temp homes_migration.wrapper

# rich text component case: wrap the original component verbatim
execute if score <homes_migration.is_string> variable matches 0 run data modify storage pandamium:temp homes_migration.wrapper set value ["",[]]
execute if score <homes_migration.is_string> variable matches 0 run data modify storage pandamium:temp homes_migration.wrapper[1] append from storage pandamium:temp homes_migration.old_name
$execute if score <homes_migration.is_string> variable matches 0 run data modify storage pandamium.db.players:io selected.entry.data.homes.$(home_slot).name set from storage pandamium:temp homes_migration.wrapper

function pandamium:utils/log {args:{message:["Fixed Data: Migrated home ",{score:{name:"<home>",objective:"variable"}}," home name to the new text component format"]}}