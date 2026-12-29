# Resets the LAST line to empty, then appends stashed entries one at a time (clear/color style: single targets only).
# Arguments: owner, path, out (list of per-char entries; head `entry` is split out here so recursion sees a frozen tail).
$execute if data storage pandamium:temp warp_write{path:"name"} run data modify storage pandamium:global player_warps[{owner:$(owner)}].name[-1] set value []
$execute unless data storage pandamium:temp warp_write{path:"name"} run data modify storage pandamium:global player_warps[{owner:$(owner)}].description[-1] set value []
execute unless data storage pandamium:temp warp_write.out[0] run return 0
data modify storage pandamium:temp warp_write.entry set from storage pandamium:temp warp_write.out[0]
function pandamium:triggers/warp/style/write_line_entry with storage pandamium:temp warp_write
