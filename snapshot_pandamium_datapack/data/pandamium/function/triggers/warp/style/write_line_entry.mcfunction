# Appends the head entry of `out` to the LAST line, then recurses on the tail (clear/color style: single targets only).
# Arguments: owner, path, out (remaining entries), entry (head entry, already copied out of `out`).
# Takes head/tail from the caller's snapshot (macro `with` freezes args at call time, so the parent's `out` never changes mid-loop).
$execute if data storage pandamium:temp warp_write{path:"name"} run data modify storage pandamium:global player_warps[{owner:$(owner)}].name[-1] append from storage pandamium:temp warp_write.entry
$execute unless data storage pandamium:temp warp_write{path:"name"} run data modify storage pandamium:global player_warps[{owner:$(owner)}].description[-1] append from storage pandamium:temp warp_write.entry
execute unless data storage pandamium:temp warp_write.out[1] run return 0
data remove storage pandamium:temp warp_write.out[0]
data remove storage pandamium:temp warp_write.entry
data modify storage pandamium:temp warp_write.entry set from storage pandamium:temp warp_write.out[0]
function pandamium:triggers/warp/style/write_line_entry with storage pandamium:temp warp_write
