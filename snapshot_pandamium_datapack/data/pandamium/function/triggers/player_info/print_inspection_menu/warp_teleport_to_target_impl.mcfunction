# Teleports to the warp of the given owner.
# Arguments: owner
data remove storage pandamium:temp warp_entry
$data modify storage pandamium:temp warp_entry set from storage pandamium:global player_warps[{owner:$(owner)}]
execute unless data storage pandamium:temp warp_entry run return run tellraw @s [{text:"[Warp] ",color:"dark_red"},{text:" Target has no warp set.",color:"red"}]
data modify storage pandamium:temp warp_tp.x set from storage pandamium:temp warp_entry.pos[0]
data modify storage pandamium:temp warp_tp.y set from storage pandamium:temp warp_entry.pos[1]
data modify storage pandamium:temp warp_tp.z set from storage pandamium:temp warp_entry.pos[2]
data modify storage pandamium:temp warp_tp.dimension set from storage pandamium:temp warp_entry.pos[3]
function pandamium:triggers/warp/teleport/run with storage pandamium:temp warp_tp
tellraw @s [{text:"[Warp] ",color:"dark_green"},{text:" Teleported to target's warp.",color:"green"}]
