#> Applies an item_font-style rainbow gradient to the LAST segment, then returns to editor.
# ensure the player's entry is in io (a previous action's save may have cleared it)
execute unless data storage pandamium.db.players:io selected.entry run function pandamium:utils/database/players/load/self
execute store result storage pandamium:temp namehome_warn.home int 1 run scoreboard players get @s namehome.target
scoreboard players set <namehome.warned> variable 0
function pandamium:triggers/namehome/edit/warn_if_empty with storage pandamium:temp namehome_warn
execute if score <namehome.warned> variable matches 1 run return 0
execute store result storage pandamium:temp namehome_line.home int 1 run scoreboard players get @s namehome.target
function pandamium:triggers/namehome/edit/rainbow_apply with storage pandamium:temp namehome_line
scoreboard players set @s namehome.grad1 0
scoreboard players set @s namehome.grad2 0
scoreboard players set @s namehome.grad_pick 0
# style changes are io-only; persist them
function pandamium:utils/database/players/save
function pandamium:triggers/namehome/edit/show
