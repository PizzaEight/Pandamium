# Resets the owner's warp description back to the leading "" sentinel only.
# Arguments: owner
$data modify storage pandamium:global player_warps[{owner:$(owner)}].description set value [""]
# refresh the dynamic warp trigger (tooltip uses the description)
$data modify storage pandamium:temp warp_ensure set value {owner:$(owner)}
function pandamium:impl/warp_triggers/ensure/main with storage pandamium:temp warp_ensure
function pandamium:triggers/warp/edit/show
