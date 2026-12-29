#> Removes all styles + color from the LAST segment (flattens gradient/rainbow first).
# Arguments: home
scoreboard players set <home.line_count> variable 0
$execute store result score <home.line_count> variable run data get storage pandamium.db.players:io selected.entry.data.homes.$(home).name
scoreboard players set <home.line_min> variable 2
execute if score <home.line_count> variable < <home.line_min> variable run return 0
$data modify storage pandamium:temp namehome_line set value {home:$(home)}
function pandamium:triggers/namehome/edit/flatten_line with storage pandamium:temp namehome_line
$data remove storage pandamium.db.players:io selected.entry.data.homes.$(home).name[-1][0].bold
$data remove storage pandamium.db.players:io selected.entry.data.homes.$(home).name[-1][0].italic
$data remove storage pandamium.db.players:io selected.entry.data.homes.$(home).name[-1][0].underlined
$data remove storage pandamium.db.players:io selected.entry.data.homes.$(home).name[-1][0].strikethrough
$data remove storage pandamium.db.players:io selected.entry.data.homes.$(home).name[-1][0].color
