# Stages grad1 from <warp.grad_pick> (already converted 1..44 color id), then returns to editor.
# Arms the second pick (Gradient button tints to this color).
# Expects the caller to have converted the clicked swatch into <warp.grad_pick> first.
scoreboard players operation @s warp.grad1 = <warp.grad_pick> variable
scoreboard players set @s warp.color 0
scoreboard players set @s warp.grad_pick 1
execute if score @s warp.mode matches 1 run return run function pandamium:triggers/warp/description/show
function pandamium:triggers/warp/name/show

