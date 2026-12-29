# Removes `trusted[index]` from the owner's warp.
# Arguments: owner, index
# disable the dynamic warp shortcut for the removed player first
data modify storage pandamium:temp warp_dis set value {}
$execute store result storage pandamium:temp warp_dis.id int 1 run data get storage pandamium:global player_warps[{owner:$(owner)}].trusted[$(index)].id
$data modify storage pandamium:temp warp_dis.alias set from storage pandamium:global player_warps[{owner:$(owner)}].trigger_alias
execute if data storage pandamium:temp warp_dis.alias run function pandamium:impl/warp_triggers/disable_if_staged
# notify the removed player (immediately if online, queued if offline)
data modify storage pandamium:temp warp_notify set value {}
$data modify storage pandamium:temp warp_notify.owner set value $(owner)
data modify storage pandamium:temp warp_notify.target set from storage pandamium:temp warp_dis.id
data modify storage pandamium:temp warp_notify.trusted set value 0b
execute if data storage pandamium:temp warp_notify.target run function pandamium:triggers/warp/players/notify with storage pandamium:temp warp_notify
$data remove storage pandamium:global player_warps[{owner:$(owner)}].trusted[$(index)]
function pandamium:triggers/warp/players/show
