#> Flattens the LAST segment to a single {text} entry, keeping its style flags.
# Drops any per-char colors/extra so new solid formatting can apply cleanly.
# Arguments: home
scoreboard players set <home.line_count> variable 0
$execute store result score <home.line_count> variable run data get storage pandamium.db.players:io selected.entry.data.homes.$(home).name
scoreboard players set <home.line_min> variable 2
execute if score <home.line_count> variable < <home.line_min> variable run return 0
# full-segment text read: concatenate every entry's .text
$data modify storage pandamium:temp namehome_text_call set value {home:$(home)}
function pandamium:triggers/namehome/edit/read_line_text with storage pandamium:temp namehome_text_call
data modify storage pandamium:temp namehome_flat.text set from storage pandamium:temp namehome_text
# capture style flags from the segment's first entry
data modify storage pandamium:temp namehome_flat.entry set value {}
data modify storage pandamium:temp namehome_flat.entry.text set string storage pandamium:temp namehome_flat.text
$execute if data storage pandamium.db.players:io selected.entry.data.homes.$(home).name[-1][0].bold run data modify storage pandamium:temp namehome_flat.entry.bold set value true
$execute if data storage pandamium.db.players:io selected.entry.data.homes.$(home).name[-1][0].italic run data modify storage pandamium:temp namehome_flat.entry.italic set value true
$execute if data storage pandamium.db.players:io selected.entry.data.homes.$(home).name[-1][0].underlined run data modify storage pandamium:temp namehome_flat.entry.underlined set value true
$execute if data storage pandamium.db.players:io selected.entry.data.homes.$(home).name[-1][0].strikethrough run data modify storage pandamium:temp namehome_flat.entry.strikethrough set value true
# rebuild the segment as one plain entry
$data modify storage pandamium:temp namehome_flat_write set value {home:$(home)}
data modify storage pandamium:temp namehome_flat_write.entry set from storage pandamium:temp namehome_flat.entry
function pandamium:triggers/namehome/edit/flatten_write with storage pandamium:temp namehome_flat_write
data remove storage pandamium:temp namehome_flat
data remove storage pandamium:temp namehome_flat_write
