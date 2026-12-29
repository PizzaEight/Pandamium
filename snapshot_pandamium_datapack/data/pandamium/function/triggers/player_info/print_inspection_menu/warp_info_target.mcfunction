# Shows detailed warp info for the target player's warp.
# Encoded score: 19000000 + owner id (id = score % 1000000, like homes)
scoreboard players operation <target_id> variable = @s warp
execute store result storage pandamium:temp arguments.owner int 1 run scoreboard players operation <target_id> variable %= #1000000 constant
function pandamium:triggers/player_info/print_inspection_menu/warp_info_target_impl with storage pandamium:temp arguments
