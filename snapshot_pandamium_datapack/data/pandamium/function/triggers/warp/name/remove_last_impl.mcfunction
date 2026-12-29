# Pops the last `[{text:"..."}]` line group from the owner's warp.
# The leading "" at name[0] is never removed: only pop when a real line exists at name[1].
# Arguments: owner
$execute if data storage pandamium:global player_warps[{owner:$(owner)}].name[1] run data remove storage pandamium:global player_warps[{owner:$(owner)}].name[-1]
# refresh the dynamic warp trigger (the alias may have changed)
$data modify storage pandamium:temp warp_ensure set value {owner:$(owner)}
function pandamium:impl/warp_triggers/ensure/main with storage pandamium:temp warp_ensure
function pandamium:triggers/warp/name/show
