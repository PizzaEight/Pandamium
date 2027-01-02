# Removes the warp entry matching the owner id.
# Arguments: owner
# tear down the dynamic trigger target first; remove_target -> remove_alias_target
# cycles the alias while it still exists, before removing the target/pruning it
data modify storage pandamium:temp warp_remove set value {}
$data modify storage pandamium:temp warp_remove.uuid set from storage pandamium:global player_warps[{owner:$(owner)}].trigger_uuid
execute if data storage pandamium:temp warp_remove.uuid run function pandamium:impl/warp_triggers/remove_target
$data remove storage pandamium:global player_warps[{owner:$(owner)}]
function pandamium:triggers/warp/print_menu/main
