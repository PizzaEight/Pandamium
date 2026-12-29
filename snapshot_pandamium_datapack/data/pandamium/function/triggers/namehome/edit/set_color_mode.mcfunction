#> Sets the unified palette mode, then returns to the open editor.
# ensure the player's entry is in io (a previous action's save may have cleared it)
execute unless data storage pandamium.db.players:io selected.entry run function pandamium:utils/database/players/load/self
# -14=single, -15=gradient. Mode persists across Add Line (rebuilds) but is
# reset to single on fresh entry (enter).
execute if score @s namehome matches -14 run scoreboard players set @s namehome.color_mode 0
execute if score @s namehome matches -14 run scoreboard players set @s namehome.grad1 0
execute if score @s namehome matches -14 run scoreboard players set @s namehome.grad2 0
execute if score @s namehome matches -14 run scoreboard players set @s namehome.grad_pick 0
execute if score @s namehome matches -15 run scoreboard players set @s namehome.color_mode 1
execute if score @s namehome matches -15 run scoreboard players set @s namehome.color 0
function pandamium:triggers/namehome/edit/show
