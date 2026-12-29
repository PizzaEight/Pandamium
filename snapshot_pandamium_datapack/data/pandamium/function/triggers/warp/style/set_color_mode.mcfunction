# Sets the unified palette mode, then returns to the open editor.
# -14=single, -15=gradient. Mode persists across Add Line (rebuilds) but is
# reset to single on fresh entry (enter) and on leaving to My Warp (edit/show).
# Switching to single clears staged gradient picks; switching to gradient
# clears the staged solid color so picks never mix.
execute if score @s warp matches -14 run scoreboard players set @s warp.color_mode 0
execute if score @s warp matches -14 run scoreboard players set @s warp.grad1 0
execute if score @s warp matches -14 run scoreboard players set @s warp.grad2 0
execute if score @s warp matches -14 run scoreboard players set @s warp.grad_pick 0
execute if score @s warp matches -15 run scoreboard players set @s warp.color_mode 1
execute if score @s warp matches -15 run scoreboard players set @s warp.color 0
execute if score @s warp.mode matches 1 run return run function pandamium:triggers/warp/description/show
function pandamium:triggers/warp/name/show