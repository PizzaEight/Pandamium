#{
#	action: "warp_trust",
#	user_id: INT (player to notify),
#	trusted: 1b added / 0b removed,
#	warp_name: display components (custom name segments, or "<owner>'s Warp" fallback),
#	named: 1b if warp_name is a custom name
#}
# Wait until the player is online, then send the trust change message.
$execute unless entity @a[scores={id=$(user_id)},limit=1] run return run function pandamium:impl/queue/utils/continue
data remove storage pandamium:temp warp_notify
$data modify storage pandamium:temp warp_notify set value {target:$(user_id),trusted:$(trusted)}
execute if data storage pandamium:queue selected.entry.warp_name run data modify storage pandamium:temp warp_notify.name set from storage pandamium:queue selected.entry.warp_name
execute if data storage pandamium:queue selected.entry.named run data modify storage pandamium:temp warp_notify.named set from storage pandamium:queue selected.entry.named
function pandamium:triggers/warp/players/notify_send with storage pandamium:temp warp_notify
