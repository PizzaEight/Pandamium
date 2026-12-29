# Loads the viewer's warp by owner id, then teleports.
# Arguments: owner
data remove storage pandamium:temp warp_entry
$data modify storage pandamium:temp warp_entry set from storage pandamium:global player_warps[{owner:$(owner)}]
execute unless data storage pandamium:temp warp_entry run return run tellraw @s [{text:"[Warp] ",color:"dark_red"},{text:"Your warp could not be found.",color:"red"}]
data modify storage pandamium:temp warp_tp.x set from storage pandamium:temp warp_entry.pos[0]
data modify storage pandamium:temp warp_tp.y set from storage pandamium:temp warp_entry.pos[1]
data modify storage pandamium:temp warp_tp.z set from storage pandamium:temp warp_entry.pos[2]
data modify storage pandamium:temp warp_tp.dimension set from storage pandamium:temp warp_entry.pos[3]
execute unless data storage pandamium:temp warp_entry.rot[0] run data modify storage pandamium:temp warp_entry.rot set value [0.0, 0.0]
data modify storage pandamium:temp warp_tp.yaw set from storage pandamium:temp warp_entry.rot[0]
data modify storage pandamium:temp warp_tp.pitch set from storage pandamium:temp warp_entry.rot[1]
function pandamium:triggers/warp/teleport/run with storage pandamium:temp warp_tp
# The My Warp dialog's Teleport button (-25) closes its dialog once arrived; the typed
# (-5/1) and dynamic-shortcut (2000000+) routes keep their behaviour.
execute if score @s warp matches -25 run dialog clear @s
function pandamium:triggers/warp/teleport/feedback
