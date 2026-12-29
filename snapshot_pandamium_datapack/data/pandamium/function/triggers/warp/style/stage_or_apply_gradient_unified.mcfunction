# Routes one unified-palette swatch (-100..-144) in gradient mode: first pick stages, second pick applies to the LAST line.
# grad_pick 0 = no staged pick yet -> stage this swatch as grad1 and rebuild the editor.
# grad_pick 1 = grad1 already staged -> stage this swatch as grad2 and run the retroactive gradient apply.
scoreboard players operation <warp.grad_pick> variable = @s warp
scoreboard players operation <warp.grad_pick> variable *= #-1 constant
scoreboard players remove <warp.grad_pick> variable 100
scoreboard players add <warp.grad_pick> variable 1
execute if score @s warp.grad_pick matches 1 run scoreboard players operation @s warp.grad2 = <warp.grad_pick> variable
execute if score @s warp.grad_pick matches 1 run scoreboard players set @s warp.color 0
execute if score @s warp.grad_pick matches 1 run return run function pandamium:triggers/warp/style/apply_gradient_unified
execute store result storage pandamium:temp warp_grad1.owner int 1 run scoreboard players get @s id
execute store result storage pandamium:temp warp_grad1.pick int 1 run scoreboard players get <warp.grad_pick> variable
execute if score @s warp.mode matches 1 run data modify storage pandamium:temp warp_grad1.desc set value true
function pandamium:triggers/warp/style/stage_grad1_next
