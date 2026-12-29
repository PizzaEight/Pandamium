# Resolves the owner id from @s warp (2000000 + owner) and teleports.
scoreboard players operation <warp.dg_owner> variable = @s warp
scoreboard players remove <warp.dg_owner> variable 2000000
execute store result storage pandamium:temp warp_dg.owner int 1 run scoreboard players get <warp.dg_owner> variable
function pandamium:triggers/warp/teleport/owner_impl with storage pandamium:temp warp_dg
# consume the command-feedback flag: only this dynamic-teleport run may print the message
data remove storage pandamium:temp warp_command_feedback
