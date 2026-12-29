# Loops `player_warps` and appends warps shared with the viewer.
# Arguments: viewer, index
# Tooltip = warp description (if any) + gray italic " - owner: <name>". Pure hover: nothing is written to the warp itself.
execute if score <warp.loop> variable >= <warp.count> variable run return 0
$data modify storage pandamium:temp warp_entry set from storage pandamium:global player_warps[$(index)]
$execute store result score <warp.owner_match> variable if data storage pandamium:temp warp_entry{owner:$(viewer)}
$execute store result score <warp.trusted_match> variable if data storage pandamium:temp warp_entry.trusted[{id:$(viewer)}]
execute if score <warp.owner_match> variable matches 1 run return run function pandamium:triggers/warp/print_menu/append_shared_next
execute if score <warp.trusted_match> variable matches 0 run return run function pandamium:triggers/warp/print_menu/append_shared_next
execute store result storage pandamium:temp warp.owner int 1 run data get storage pandamium:temp warp_entry.owner
function pandamium:triggers/warp/description/ensure_sentinel with storage pandamium:temp warp
$data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.actions append value {label:[""],tooltip:"Teleport to this player warp",action:{type:"minecraft:run_command",command:"trigger warp set -10000$(index)"}}
execute if data storage pandamium:temp warp_entry.name[1] run data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.actions[-1].label append from storage pandamium:temp warp_entry.name[][]
execute unless data storage pandamium:temp warp_entry.name[1] run function pandamium:triggers/warp/print_menu/append_unnamed_label
data remove storage pandamium:temp warp_entry_tooltip
data modify storage pandamium:temp warp_entry_tooltip set value []
execute if data storage pandamium:temp warp_entry.description[1] run data modify storage pandamium:temp warp_entry_tooltip append from storage pandamium:temp warp_entry.description[][]
function pandamium:triggers/warp/print_menu/append_owner_suffix
execute if data storage pandamium:temp warp_entry_tooltip[0] run data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.actions[-1].tooltip set from storage pandamium:temp warp_entry_tooltip
function pandamium:triggers/warp/print_menu/append_shared_next

