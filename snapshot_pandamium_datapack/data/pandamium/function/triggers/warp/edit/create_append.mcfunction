# Appends a blank warp entry for the owner if none exists.
# `name` and `description` start with [""]: the leading "" is a style-reset sentinel.
# Arguments: owner
$execute unless data storage pandamium:global player_warps[{owner:$(owner)}] run data modify storage pandamium:global player_warps append value {owner:$(owner),name:[""],description:[""],trusted:[],pos:[0d,0d,0d,"minecraft:overworld"],plain_name:"",hour_id:0}
$execute store result storage pandamium:global player_warps[{owner:$(owner)}].hour_id int 1 run scoreboard players get <hour_id> global
