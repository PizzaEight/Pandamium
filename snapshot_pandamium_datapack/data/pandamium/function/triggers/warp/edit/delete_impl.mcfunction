# Removes the warp entry matching the owner id.
# Arguments: owner
# tear down the dynamic trigger target first
data modify storage pandamium:temp warp_remove set value {}
$data modify storage pandamium:temp warp_remove.uuid set from storage pandamium:global player_warps[{owner:$(owner)}].trigger_uuid
# cycle the old alias so clients drop stale /trigger suggestions before it is removed
data modify storage pandamium:temp warp_cycle set value {trigger_name:"warp"}
$data modify storage pandamium:temp warp_cycle.alias set from storage pandamium:global player_warps[{owner:$(owner)}].trigger_alias
function pandamium:impl/dynamic_triggers/cycle_objective/main with storage pandamium:temp warp_cycle
data remove storage pandamium:temp warp_cycle
execute if data storage pandamium:temp warp_remove.uuid run function pandamium:impl/warp_triggers/remove_target
$data remove storage pandamium:global player_warps[{owner:$(owner)}]
function pandamium:triggers/warp/print_menu/main
