# Shows the Name Warp editor (mode 0).
scoreboard players set @s warp.mode 0
execute store result storage pandamium:temp warp.owner int 1 run scoreboard players get @s id
function pandamium:triggers/warp/name/show_impl with storage pandamium:temp warp
