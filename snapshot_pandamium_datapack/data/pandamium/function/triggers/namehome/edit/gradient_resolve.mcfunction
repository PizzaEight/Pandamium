#> Resolves staged grad1/grad2 color ids (1..44) to hex in pandamium:temp namehome_input.grad1_hex/grad2_hex.
# Start/end RGB land in <home.start_*>/<home.end_*> variable scores for the interpolation loop.
execute store result score <home.gid> variable run scoreboard players get @s namehome.grad1
function pandamium:triggers/namehome/edit/grad_id_to_hex
data modify storage pandamium:temp namehome_input.grad1_hex set from storage pandamium:temp namehome_hex
execute store result score <home.start_red> variable run scoreboard players get <home.hex_red> variable
execute store result score <home.start_green> variable run scoreboard players get <home.hex_green> variable
execute store result score <home.start_blue> variable run scoreboard players get <home.hex_blue> variable
execute store result score <home.gid> variable run scoreboard players get @s namehome.grad2
function pandamium:triggers/namehome/edit/grad_id_to_hex
data modify storage pandamium:temp namehome_input.grad2_hex set from storage pandamium:temp namehome_hex
execute store result score <home.end_red> variable run scoreboard players get <home.hex_red> variable
execute store result score <home.end_green> variable run scoreboard players get <home.hex_green> variable
execute store result score <home.end_blue> variable run scoreboard players get <home.hex_blue> variable
