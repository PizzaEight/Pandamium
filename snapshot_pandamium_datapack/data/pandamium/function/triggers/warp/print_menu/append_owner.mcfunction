# Loops `player_warps` to find the viewer's own warp.
# Arguments: viewer
execute if score <warp.loop> variable >= <warp.count> variable run return 0
execute store result storage pandamium:temp warp.index int 1 run scoreboard players get <warp.loop> variable
$data modify storage pandamium:temp warp_entry set from storage pandamium:global player_warps[$(index)]
$execute if data storage pandamium:temp warp_entry{owner:$(viewer)} run return run function pandamium:triggers/warp/print_menu/append_owner_found with storage pandamium:temp warp
scoreboard players add <warp.loop> variable 1
# refresh macro index BEFORE recursing so the next iteration's $(index) is current, not lagged
execute store result storage pandamium:temp warp.index int 1 run scoreboard players get <warp.loop> variable
function pandamium:triggers/warp/print_menu/append_owner with storage pandamium:temp warp
