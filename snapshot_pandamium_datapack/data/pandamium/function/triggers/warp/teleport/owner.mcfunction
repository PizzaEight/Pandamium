# Teleports the viewer to their own warp.
# Called both from the dialog button (score -5, silent) and from `/trigger warp` (score 1, show feedback):
execute if score @s warp matches 1 run data modify storage pandamium:temp warp_command_feedback set value 1b
execute store result storage pandamium:temp warp.owner int 1 run scoreboard players get @s id
function pandamium:triggers/warp/teleport/owner_impl with storage pandamium:temp warp
