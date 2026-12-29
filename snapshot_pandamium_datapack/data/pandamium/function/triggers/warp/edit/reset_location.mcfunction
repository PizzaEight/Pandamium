# Resets the caller's warp location to where they stand.
execute store result storage pandamium:temp warp.owner int 1 run scoreboard players get @s id
function pandamium:triggers/warp/edit/set_location with storage pandamium:temp warp
function pandamium:triggers/warp/edit/show
