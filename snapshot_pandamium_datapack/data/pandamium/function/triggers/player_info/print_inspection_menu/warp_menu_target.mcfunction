# Opens the warp menu dialog for the target player's warp.
# Encoded score: 17000000 + owner id (id = score % 1000000, like homes)
scoreboard players operation <target_id> variable = @s warp
execute store result storage pandamium:temp arguments.owner int 1 run scoreboard players operation <target_id> variable %= #1000000 constant
# Encode staff click scores BEFORE invoking the macro impl (macro arguments bind at invocation time):
scoreboard players operation <warp.encoded> variable = <target_id> variable
scoreboard players add <warp.encoded> variable 21000000
execute store result storage pandamium:temp arguments.encoded_tp int 1 run scoreboard players get <warp.encoded> variable
scoreboard players operation <warp.encoded> variable = <target_id> variable
scoreboard players add <warp.encoded> variable 22000000
execute store result storage pandamium:temp arguments.encoded_delete int 1 run scoreboard players get <warp.encoded> variable
scoreboard players operation <warp.encoded> variable = <target_id> variable
scoreboard players add <warp.encoded> variable 18000000
execute store result storage pandamium:temp arguments.encoded_trusted int 1 run scoreboard players get <warp.encoded> variable
function pandamium:triggers/player_info/print_inspection_menu/warp_menu_target_impl with storage pandamium:temp arguments
