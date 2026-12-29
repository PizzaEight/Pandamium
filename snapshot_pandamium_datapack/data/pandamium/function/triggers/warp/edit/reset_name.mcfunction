# Clears the caller's warp name.
execute store result storage pandamium:temp warp.owner int 1 run scoreboard players get @s id
function pandamium:triggers/warp/edit/reset_name_impl with storage pandamium:temp warp
