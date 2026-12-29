# Warp trust change notification for a player who was offline when it happened.
# Entry arguments: user_id (player to notify), trusted (1b added / 0b removed), warp_name (optional)
data modify storage pandamium:queue selected.entry.meta.name set value "Warp Trust Notification"
execute unless data storage pandamium:queue selected.entry.user_id run data modify storage pandamium:queue selected.entry.meta.cancel set value 1b
execute unless data storage pandamium:queue selected.entry.trusted run data modify storage pandamium:queue selected.entry.meta.cancel set value 1b
