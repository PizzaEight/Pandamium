#> Routes one unified-palette swatch (-100..-143) in gradient mode.
# First pick stages as grad1; second pick stages as grad2 and applies the gradient.
scoreboard players operation <home.grad_pick> variable = @s namehome
scoreboard players operation <home.grad_pick> variable *= #-1 constant
scoreboard players remove <home.grad_pick> variable 100
scoreboard players add <home.grad_pick> variable 1
execute if score @s namehome.grad_pick matches 1 run scoreboard players operation @s namehome.grad2 = <home.grad_pick> variable
execute if score @s namehome.grad_pick matches 1 run scoreboard players set @s namehome.color 0
execute if score @s namehome.grad_pick matches 1 run return run function pandamium:triggers/namehome/edit/apply_gradient_unified
execute store result score <home.gid> variable run scoreboard players get <home.grad_pick> variable
scoreboard players operation @s namehome.grad1 = <home.gid> variable
scoreboard players set @s namehome.color 0
scoreboard players set @s namehome.grad_pick 1
function pandamium:triggers/namehome/edit/show
