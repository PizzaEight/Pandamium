# Pops the last `[{text:"..."}]` line group from the owner's warp.
# Arguments: owner
$execute if data storage pandamium:global player_warps[{owner:$(owner)}].description[1] run data remove storage pandamium:global player_warps[{owner:$(owner)}].description[-1]
function pandamium:triggers/warp/description/show
