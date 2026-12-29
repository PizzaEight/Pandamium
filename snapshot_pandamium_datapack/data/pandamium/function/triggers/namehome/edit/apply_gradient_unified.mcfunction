#> Applies the staged gradient (namehome.grad1/grad2) to the LAST segment, then returns to editor.
# ensure the player's entry is in io (a previous action's save may have cleared it)
execute unless data storage pandamium.db.players:io selected.entry run function pandamium:utils/database/players/load/self
execute store result storage pandamium:temp namehome_line.home int 1 run scoreboard players get @s namehome.target
function pandamium:triggers/namehome/edit/gradient_apply with storage pandamium:temp namehome_line
scoreboard players set @s namehome.grad1 0
scoreboard players set @s namehome.grad2 0
scoreboard players set @s namehome.grad_pick 0
# style changes are io-only; persist them
function pandamium:utils/database/players/save
function pandamium:triggers/namehome/edit/show
