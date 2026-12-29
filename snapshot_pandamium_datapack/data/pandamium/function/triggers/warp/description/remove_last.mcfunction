# Removes the last warp description segment.
execute store result storage pandamium:temp warp.owner int 1 run scoreboard players get @s id
function pandamium:triggers/warp/description/remove_last_impl with storage pandamium:temp warp
