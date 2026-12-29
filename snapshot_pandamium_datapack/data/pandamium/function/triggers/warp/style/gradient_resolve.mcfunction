# Resolves staged grad1/grad2 color ids (1..44) to hex in warp_input.grad1_hex/grad2_hex.
# Start/end RGB land in <warp.g?> variable scores for the interpolation loop.
execute store result score <warp.gid> variable run scoreboard players get @s warp.grad1
function pandamium:triggers/warp/style/grad_id_to_hex
data modify storage pandamium:temp warp_input.grad1_hex set from storage pandamium:temp warp_hex
execute store result score <warp.start_red> variable run scoreboard players get <warp.hex_red> variable
execute store result score <warp.start_green> variable run scoreboard players get <warp.hex_green> variable
execute store result score <warp.start_blue> variable run scoreboard players get <warp.hex_blue> variable
execute store result score <warp.gid> variable run scoreboard players get @s warp.grad2
function pandamium:triggers/warp/style/grad_id_to_hex
data modify storage pandamium:temp warp_input.grad2_hex set from storage pandamium:temp warp_hex
execute store result score <warp.end_red> variable run scoreboard players get <warp.hex_red> variable
execute store result score <warp.end_green> variable run scoreboard players get <warp.hex_green> variable
execute store result score <warp.end_blue> variable run scoreboard players get <warp.hex_blue> variable
