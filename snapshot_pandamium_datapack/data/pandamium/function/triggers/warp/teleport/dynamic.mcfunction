# Teleports to the warp encoded in a dynamic trigger score (2000000 + owner id).
scoreboard players operation <warp.dyn_owner> variable = @s warp
scoreboard players remove <warp.dyn_owner> variable 2000000
execute store result storage pandamium:temp warp_dyn.owner int 1 run scoreboard players get <warp.dyn_owner> variable
execute store result storage pandamium:temp warp_dyn.viewer int 1 run scoreboard players get @s id
# mark this teleport as command-initiated: only then the "Teleported to ..." feedback is shown
# (dialog-button teleports must stay silent)
data modify storage pandamium:temp warp_command_feedback set value 1b
function pandamium:triggers/warp/teleport/dynamic_check with storage pandamium:temp warp_dyn
