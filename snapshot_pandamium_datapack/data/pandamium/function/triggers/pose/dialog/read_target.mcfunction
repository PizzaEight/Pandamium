# Reads the armour stand at the raycast hit into the PLAYER's pose.dialog_nbt (snowball context).
# Storage is per-executor, so the snowball writes into the player's storage by running as the
# source player; the hit stand is selected as the armour stand nearest the snowball (the raycast
# teleports the snowball into the hit stand, so "nearest" is the hit one).
function pandamium:utils/raycast/to_entity/armor_stand
execute if score <hit_target> variable matches 1 as @a[tag=source,limit=1] run data modify storage pandamium:temp pose.dialog_nbt set from entity @e[type=armor_stand,limit=1,sort=nearest]
# Store the armor stand's current pose type scoreboard for dialog highlighting
execute if score <hit_target> variable matches 1 as @e[type=armor_stand,limit=1,sort=nearest] run scoreboard players operation <pose_type> variable = @s as_pose_type
execute if score <hit_target> variable matches 1 as @e[type=armor_stand,limit=1,sort=nearest] run scoreboard players operation <head_pose_type> variable = @s as_head_pose_type
execute if score <hit_target> variable matches 1 as @a[tag=source,limit=1] run scoreboard players operation <pose_type_var> variable = <pose_type> variable
execute if score <hit_target> variable matches 1 as @a[tag=source,limit=1] run execute store result storage pandamium:temp pose.current_pose_type int 1 run scoreboard players get <pose_type_var> variable
# Menu-open feedback: burst surrounds the hit stand itself (not the snowball/eyes).
execute if score <hit_target> variable matches 1 as @e[type=armor_stand,limit=1,sort=nearest] at @s run function pandamium:impl/pose/menu_open_fx
function pandamium:utils/kill_technical_entity_discretely