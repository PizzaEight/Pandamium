#> Clears all styles + color from the LAST segment, then returns to the open editor.
# ensure the player's entry is in io (a previous action's save may have cleared it)
execute unless data storage pandamium.db.players:io selected.entry run function pandamium:utils/database/players/load/self
execute store result storage pandamium:temp namehome_line.home int 1 run scoreboard players get @s namehome.target
function pandamium:triggers/namehome/edit/clear_line with storage pandamium:temp namehome_line
data remove storage pandamium:temp namehome_line
# style changes are io-only; persist them
function pandamium:utils/database/players/save
function pandamium:triggers/namehome/edit/show
