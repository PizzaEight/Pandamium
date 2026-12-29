# Deletes the caller's warp.
execute store result storage pandamium:temp warp.owner int 1 run scoreboard players get @s id
function pandamium:triggers/warp/edit/delete_impl with storage pandamium:temp warp
