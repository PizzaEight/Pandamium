# Resets the owner's warp name back to the leading "" sentinel only.
# Arguments: owner
$data modify storage pandamium:global player_warps[{owner:$(owner)}].name set value [""]
$data remove storage pandamium:global player_warps[{owner:$(owner)}].plain_name
# refresh the dynamic warp trigger (falls back to warp.<username>_s_warp)
$data modify storage pandamium:temp warp_ensure set value {owner:$(owner)}
function pandamium:impl/warp_triggers/ensure/main with storage pandamium:temp warp_ensure
function pandamium:triggers/warp/edit/show
