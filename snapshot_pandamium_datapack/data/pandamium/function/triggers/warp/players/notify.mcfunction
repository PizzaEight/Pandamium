# Tells player $(target) about a warp trust change: immediately if they are online,
# otherwise queues a warp_trust notification that sends when they next join.
# Arguments: owner (warp owner id), target (player id to notify), trusted (1b added, 0b removed)
# Resolves the display segments into warp_notify.name: the warp's custom name segments
# (named:1b) or the "<owner>'s Warp" fallback (named:0b), like teleport/feedback.
data remove storage pandamium:temp warp_notify
$data modify storage pandamium:temp warp_notify set value {target:$(target),trusted:$(trusted),named:0b}
$execute store result storage pandamium:temp warp_notify.named byte 1 if data storage pandamium:global player_warps[{owner:$(owner)}].name[1]
$data modify storage pandamium:temp warp_notify.name set from storage pandamium:global player_warps[{owner:$(owner)}].name
execute unless data storage pandamium:temp warp_notify{named:1b} run data modify storage pandamium:temp warp_notify.name set value []
execute unless data storage pandamium:temp warp_notify{named:1b} run data modify storage pandamium:temp warp_owner_lookup set value {}
$execute unless data storage pandamium:temp warp_notify{named:1b} run data modify storage pandamium:temp warp_owner_lookup.id set value $(owner)
execute unless data storage pandamium:temp warp_notify{named:1b} run function pandamium:utils/database/players/load/from_id with storage pandamium:temp warp_owner_lookup
execute unless data storage pandamium:temp warp_notify{named:1b} if data storage pandamium.db.players:io selected.entry.username run data modify storage pandamium:temp warp_notify.name append value {text:"",color:"white",bold:true}
execute unless data storage pandamium:temp warp_notify{named:1b} if data storage pandamium.db.players:io selected.entry.username run data modify storage pandamium:temp warp_notify.name[-1].text set from storage pandamium.db.players:io selected.entry.username
execute unless data storage pandamium:temp warp_notify{named:1b} run data modify storage pandamium:temp warp_notify.name append value {text:"'s Warp",color:"white",bold:true}
$execute if entity @a[scores={id=$(target)},limit=1] run function pandamium:triggers/warp/players/notify_send with storage pandamium:temp warp_notify
$execute unless entity @a[scores={id=$(target)},limit=1] run data modify storage pandamium:queue entries append value {action:"warp_trust",user_id:$(target),trusted:$(trusted)}
$execute unless entity @a[scores={id=$(target)},limit=1] run data modify storage pandamium:queue entries[-1].warp_name set from storage pandamium:temp warp_notify.name
$execute unless entity @a[scores={id=$(target)},limit=1] run data modify storage pandamium:queue entries[-1].named set from storage pandamium:temp warp_notify.named
