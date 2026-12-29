# Clears the caller's warp description.
execute store result storage pandamium:temp warp.owner int 1 run scoreboard players get @s id
function pandamium:triggers/warp/description/reset_impl with storage pandamium:temp warp
