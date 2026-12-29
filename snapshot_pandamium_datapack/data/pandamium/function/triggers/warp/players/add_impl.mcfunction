# Appends the resolved player id to `trusted` if named.
# Arguments: owner, target
execute store result score <warp.owner> variable run data get storage pandamium:temp warp_input.owner
execute store result score <warp.target> variable run data get storage pandamium:temp warp_input.target
execute if score <warp.owner> variable = <warp.target> variable run return run function pandamium:triggers/warp/players/self_warning
# notify the newly trusted player (immediately if online, queued if offline) unless already trusted
$execute unless data storage pandamium:global player_warps[{owner:$(owner)}].trusted[{id:$(target)}] run function pandamium:triggers/warp/players/notify {owner:$(owner),target:$(target),trusted:1b}
$execute unless data storage pandamium:global player_warps[{owner:$(owner)}].trusted[{id:$(target)}] run data modify storage pandamium:global player_warps[{owner:$(owner)}].trusted append value {id:$(target)}
# refresh the dynamic warp trigger + enable the shortcut for the newly trusted player
$data modify storage pandamium:temp warp_ensure set value {owner:$(owner)}
function pandamium:impl/warp_triggers/ensure/main with storage pandamium:temp warp_ensure
data remove storage pandamium:temp warp_input
execute if data storage pandamium:temp warp_search.search run return run function pandamium:triggers/warp/players/search with storage pandamium:temp warp_search
function pandamium:triggers/warp/players/show
