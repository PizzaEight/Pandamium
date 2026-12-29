# Removes trusted[0] from the target player's warp.
# Arguments: owner
# disable the dynamic warp shortcut for the removed player first
data modify storage pandamium:temp warp_dis set value {}
$execute store result storage pandamium:temp warp_dis.id int 1 run data get storage pandamium:global player_warps[{owner:$(owner)}].trusted[0].id
$data modify storage pandamium:temp warp_dis.alias set from storage pandamium:global player_warps[{owner:$(owner)}].trigger_alias
execute if data storage pandamium:temp warp_dis.alias run function pandamium:impl/warp_triggers/disable_if_staged
$data remove storage pandamium:global player_warps[{owner:$(owner)}].trusted[0]
# Refresh the trusted list
function pandamium:triggers/player_info/print_inspection_menu/warp_trusted_with_target with storage pandamium:temp arguments
