# Loads the caller's warp entry for description editing.
# Arguments: owner
data remove storage pandamium:temp warp_entry
$data modify storage pandamium:temp warp_entry set from storage pandamium:global player_warps[{owner:$(owner)}]
execute unless data storage pandamium:temp warp_entry run return run function pandamium:triggers/warp/print_menu/main
function pandamium:triggers/warp/description/ensure_sentinel with storage pandamium:temp warp
function pandamium:triggers/warp/description/build
