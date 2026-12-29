# Shows the Description editor (mode 1).
scoreboard players set @s warp.mode 1
execute store result storage pandamium:temp warp.owner int 1 run scoreboard players get @s id
function pandamium:triggers/warp/description/show_impl with storage pandamium:temp warp
