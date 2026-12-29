#> Toggles a style key across every entry in the LAST segment, preserving per-character colors.
# Arguments: home, key
# normalize: ensure the args also live in namehome_toggle (the recursion reads them from storage)
$data modify storage pandamium:temp namehome_toggle.home set value $(home)
$data modify storage pandamium:temp namehome_toggle.key set value "$(key)"
scoreboard players set <home.line_count> variable 0
$execute store result score <home.line_count> variable run data get storage pandamium.db.players:io selected.entry.data.homes.$(home).name
scoreboard players set <home.line_min> variable 2
execute if score <home.line_count> variable < <home.line_min> variable run return 0
# Choose add/remove from the first character; toggles always keep a segment's style consistent.
data remove storage pandamium:temp namehome_toggle.entries
$data modify storage pandamium:temp namehome_toggle.entries set from storage pandamium.db.players:io selected.entry.data.homes.$(home).name[-1]
data remove storage pandamium:temp namehome_toggle.remove
$execute if data storage pandamium.db.players:io selected.entry.data.homes.$(home).name[-1][0].$(key) run data modify storage pandamium:temp namehome_toggle.remove set value 1b
# Rebuild the segment from copied entries so each entry retains its own color and other component data.
$data modify storage pandamium.db.players:io selected.entry.data.homes.$(home).name[-1] set value []
function pandamium:triggers/namehome/edit/toggle_line_entries with storage pandamium:temp namehome_toggle
# keep DB in sync (toggle operates on io directly; save here like other actions)
function pandamium:utils/database/players/save
