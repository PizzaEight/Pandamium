# Applies the staged gradient (warp.grad1/grad2) to the LAST line, then returns to editor.
# Second pick complete: grad1/grad2 both staged. Consumes the picks after applying.
execute store result storage pandamium:temp warp_line.owner int 1 run scoreboard players get @s id
data modify storage pandamium:temp warp_line.path set value "name"
data modify storage pandamium:temp warp_line.min set value 2
execute if score @s warp.mode matches 1 run data modify storage pandamium:temp warp_line.path set value "description"
execute if score @s warp.mode matches 1 run data modify storage pandamium:temp warp_line.min set value 2
function pandamium:triggers/warp/style/gradient_apply with storage pandamium:temp warp_line
scoreboard players set @s warp.grad1 0
scoreboard players set @s warp.grad2 0
scoreboard players set @s warp.grad_pick 0
execute if score @s warp.mode matches 1 run return run function pandamium:triggers/warp/description/show
function pandamium:triggers/warp/name/show

