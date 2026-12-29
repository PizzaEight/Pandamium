# Writes one flattened entry back to the LAST line (clear/color style: single targets only).
# Arguments: owner, path, entry.
$execute if data storage pandamium:temp warp_flat_write{path:"name"} run data modify storage pandamium:global player_warps[{owner:$(owner)}].name[-1] set value []
$execute unless data storage pandamium:temp warp_flat_write{path:"name"} run data modify storage pandamium:global player_warps[{owner:$(owner)}].description[-1] set value []
data modify storage pandamium:temp warp_flat_write.entry_copy set from storage pandamium:temp warp_flat_write.entry
$execute if data storage pandamium:temp warp_flat_write{path:"name"} run data modify storage pandamium:global player_warps[{owner:$(owner)}].name[-1] append from storage pandamium:temp warp_flat_write.entry_copy
$execute unless data storage pandamium:temp warp_flat_write{path:"name"} run data modify storage pandamium:global player_warps[{owner:$(owner)}].description[-1] append from storage pandamium:temp warp_flat_write.entry_copy
data remove storage pandamium:temp warp_flat_write.entry_copy
