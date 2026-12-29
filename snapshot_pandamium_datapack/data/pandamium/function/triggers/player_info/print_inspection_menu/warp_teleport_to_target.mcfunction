# Teleports the viewer to the target player's warp.
# Encoded score: 21000000 + owner id (id = score % 1000000, like homes)
gamemode spectator
scoreboard players operation <target_id> variable = @s warp
execute store result storage pandamium:temp arguments.owner int 1 run scoreboard players operation <target_id> variable %= #1000000 constant
function pandamium:triggers/player_info/print_inspection_menu/warp_teleport_to_target_impl with storage pandamium:temp arguments
