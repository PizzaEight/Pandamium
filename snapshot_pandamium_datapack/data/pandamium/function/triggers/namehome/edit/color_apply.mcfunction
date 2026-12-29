#> Applies the resolved solid color (pandamium:temp namehome_input.color) to the LAST segment.
# Arguments: home
scoreboard players set <home.line_count> variable 0
$execute store result score <home.line_count> variable run data get storage pandamium.db.players:io selected.entry.data.homes.$(home).name
scoreboard players set <home.line_min> variable 2
execute if score <home.line_count> variable < <home.line_min> variable run return 0
$data modify storage pandamium:temp namehome_line set value {home:$(home)}
function pandamium:triggers/namehome/edit/flatten_line with storage pandamium:temp namehome_line
$data modify storage pandamium.db.players:io selected.entry.data.homes.$(home).name[-1][0].color set from storage pandamium:temp namehome_input.color
