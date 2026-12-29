# Fresh entry to the description editor from My Warp: reset gradient staging + color mode to defaults.
# Retroactive style/color live on the lines themselves, so no staged style/color scores exist.
# Color mode resets to single (0) here; rebuilds (show/add/remove/picks) keep it.
scoreboard players set @s warp.mode 1
scoreboard players set @s warp.color_mode 0
scoreboard players set @s warp.grad1 0
scoreboard players set @s warp.grad2 0
scoreboard players set @s warp.grad_pick 0
execute store result storage pandamium:temp warp.owner int 1 run scoreboard players get @s id
function pandamium:triggers/warp/description/show_impl with storage pandamium:temp warp
