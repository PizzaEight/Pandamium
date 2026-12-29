# Saves the caller's position and dimension to their warp.
# Arguments: owner
$execute store result storage pandamium:global player_warps[{owner:$(owner)}].pos[0] double 1 run data get entity @s Pos[0]
$execute store result storage pandamium:global player_warps[{owner:$(owner)}].pos[1] double 1 run data get entity @s Pos[1]
$execute store result storage pandamium:global player_warps[{owner:$(owner)}].pos[2] double 1 run data get entity @s Pos[2]
$execute store result storage pandamium:global player_warps[{owner:$(owner)}].rot[0] float 1 run data get entity @s Rotation[0]
$execute store result storage pandamium:global player_warps[{owner:$(owner)}].rot[1] float 1 run data get entity @s Rotation[1]
$execute if dimension minecraft:overworld run data modify storage pandamium:global player_warps[{owner:$(owner)}].pos[3] set value "minecraft:overworld"
$execute if dimension minecraft:the_nether run data modify storage pandamium:global player_warps[{owner:$(owner)}].pos[3] set value "minecraft:the_nether"
$execute if dimension minecraft:the_end run data modify storage pandamium:global player_warps[{owner:$(owner)}].pos[3] set value "minecraft:the_end"
# refresh the time set stamp (warp equivalent of home hour_id/hour_id)
$execute store result storage pandamium:global player_warps[{owner:$(owner)}].hour_id int 1 run scoreboard players get <hour_id> global
