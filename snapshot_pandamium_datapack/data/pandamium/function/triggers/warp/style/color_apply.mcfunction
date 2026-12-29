# Applies the resolved solid color (warp_input.color) to the LAST line.
# Arguments: owner, path, min
scoreboard players set <warp.line_count> variable 0
$execute store result score <warp.line_count> variable run data get storage pandamium:global player_warps[{owner:$(owner)}].$(path)
$scoreboard players set <warp.line_min> variable $(min)
execute if score <warp.line_count> variable < <warp.line_min> variable run return 0
$data modify storage pandamium:temp warp_line set value {owner:$(owner),path:"$(path)",min:$(min)}
function pandamium:triggers/warp/style/flatten_line with storage pandamium:temp warp_line
$data modify storage pandamium:global player_warps[{owner:$(owner)}].$(path)[-1][0].color set from storage pandamium:temp warp_input.color
