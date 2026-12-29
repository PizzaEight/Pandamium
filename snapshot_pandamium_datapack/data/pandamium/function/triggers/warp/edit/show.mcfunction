# Shows the My Warp editor for the caller's warp.
# Leaving the name/description editors resets gradient staging + color mode to defaults.
# Retroactive style/color live on the lines themselves, so no staged style/color scores exist.
# Color mode also resets to single (0): reopening an editor starts in single mode.
scoreboard players set @s warp.color_mode 0
scoreboard players set @s warp.grad1 0
scoreboard players set @s warp.grad2 0
scoreboard players set @s warp.grad_pick 0
execute store result storage pandamium:temp warp.owner int 1 run scoreboard players get @s id
function pandamium:triggers/warp/edit/show_impl with storage pandamium:temp warp
