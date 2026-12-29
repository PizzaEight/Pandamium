# Removes the last warp name segment.
execute store result storage pandamium:temp warp.owner int 1 run scoreboard players get @s id
function pandamium:triggers/warp/name/remove_last_impl with storage pandamium:temp warp
