# Deletes the target player's warp.
# Arguments: owner
# tear down the dynamic trigger alias first (same as the owner's own delete)
data modify storage pandamium:temp warp_remove set value {}
$data modify storage pandamium:temp warp_remove.uuid set from storage pandamium:global player_warps[{owner:$(owner)}].trigger_uuid
execute if data storage pandamium:temp warp_remove.uuid run function pandamium:impl/warp_triggers/remove_target
$data remove storage pandamium:global player_warps[{owner:$(owner)}]
tellraw @s [{text:"[Warp] ",color:"dark_green"},{text:" Deleted target's warp.",color:"green"}]
