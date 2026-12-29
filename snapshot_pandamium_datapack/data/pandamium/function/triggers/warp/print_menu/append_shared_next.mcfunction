# Advances the shared-warp loop to the next index.
scoreboard players add <warp.loop> variable 1
execute store result storage pandamium:temp warp.index int 1 run scoreboard players get <warp.loop> variable
function pandamium:triggers/warp/print_menu/append_shared with storage pandamium:temp warp
