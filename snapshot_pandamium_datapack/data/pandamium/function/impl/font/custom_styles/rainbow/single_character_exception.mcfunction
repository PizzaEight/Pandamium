data modify storage pandamium:text result.text set from storage do:io output[0]
data remove storage pandamium:text result.extra
execute if score @s font.color_target matches 1 run scoreboard players set <red> variable 255
execute if score @s font.color_target matches 1 run scoreboard players set <green> variable 0
execute if score @s font.color_target matches 1 run scoreboard players set <blue> variable 127
execute if score @s font.color_target matches 1 run function pandamium:impl/font/apply_style/shadow/compose_rgb
execute if score @s font.color_target matches 1 run return run function pandamium:impl/font/apply_style/shadow/set {ns:"pandamium:text",path:"result.shadow_color"}
data modify storage pandamium:text result.color set value "#FF007F"
