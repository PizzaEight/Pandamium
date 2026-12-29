# Loads `player_warps[index]` and checks owner/trusted access.
# Arguments: index, viewer
data remove storage pandamium:temp warp_entry
$data modify storage pandamium:temp warp_entry set from storage pandamium:global player_warps[$(index)]
execute store result storage pandamium:temp warp.viewer int 1 run scoreboard players get @s id
data modify storage pandamium:temp warp_tp.x set from storage pandamium:temp warp_entry.pos[0]
data modify storage pandamium:temp warp_tp.y set from storage pandamium:temp warp_entry.pos[1]
data modify storage pandamium:temp warp_tp.z set from storage pandamium:temp warp_entry.pos[2]
data modify storage pandamium:temp warp_tp.dimension set from storage pandamium:temp warp_entry.pos[3]
execute unless data storage pandamium:temp warp_entry.rot[0] run data modify storage pandamium:temp warp_entry.rot set value [0.0, 0.0]
data modify storage pandamium:temp warp_tp.yaw set from storage pandamium:temp warp_entry.rot[0]
data modify storage pandamium:temp warp_tp.pitch set from storage pandamium:temp warp_entry.rot[1]
execute store result score <warp.owner_id> variable run data get storage pandamium:temp warp_entry.owner
execute store result score <warp.viewer_id> variable run scoreboard players get @s id
$execute store result score <warp.trusted_match> variable if data storage pandamium:temp warp_entry.trusted[{id:$(viewer)}]
# Warps-menu buttons land here: close the dialog after a successful teleport (the two
# success branches below); failed access falls through to the tellraw with no clear.
execute if score <warp.owner_id> variable = <warp.viewer_id> variable run dialog clear @s
execute if score <warp.trusted_match> variable matches 1 run dialog clear @s
execute if score <warp.owner_id> variable = <warp.viewer_id> variable run return run function pandamium:triggers/warp/teleport/run with storage pandamium:temp warp_tp
execute if score <warp.owner_id> variable = <warp.viewer_id> variable run return run function pandamium:triggers/warp/teleport/feedback
execute if score <warp.trusted_match> variable matches 1 run return run function pandamium:triggers/warp/teleport/run with storage pandamium:temp warp_tp
execute if score <warp.trusted_match> variable matches 1 run return run function pandamium:triggers/warp/teleport/feedback
tellraw @s [{text:"[Warp] ",color:"dark_red"},{text:"You do not have access to that warp.",color:"red"}]
