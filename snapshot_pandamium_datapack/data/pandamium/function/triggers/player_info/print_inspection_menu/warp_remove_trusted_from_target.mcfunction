# Removes trusted[0] from the target player's warp.
# Encoded score: -19000000 - owner id (id = score % 1000000, like homes)
# The macro lines were moved to the impl because this wrapper is called directly
# from warp/logic (without `with storage`), so macros would have no bound arguments.
scoreboard players operation <target_id> variable = @s warp
execute if score <target_id> variable matches ..-1 run scoreboard players operation <target_id> variable *= #-1 constant
execute store result storage pandamium:temp arguments.owner int 1 run scoreboard players operation <target_id> variable %= #1000000 constant
function pandamium:triggers/player_info/print_inspection_menu/warp_remove_trusted_from_target_impl with storage pandamium:temp arguments
