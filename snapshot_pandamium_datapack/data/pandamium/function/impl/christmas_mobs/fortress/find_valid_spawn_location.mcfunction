# find location (players with the Christmas Mobs gameplay option set to "Decreased" only pass a 7.5% roll instead of 15%)
execute if score @s optn.disable_christmas_mobs matches 2 unless predicate pandamium:075_pct run return run tellraw @a[scores={send_extra_debug_info=2..}] {italic:true,color:gray,text:"[Pandamium: RNG Failed to spawn Christmas Mob]"}
execute unless score @s optn.disable_christmas_mobs matches 2 unless predicate pandamium:15_pct run return run tellraw @a[scores={send_extra_debug_info=2..}] {italic:true,color:gray,text:"[Pandamium: RNG Failed to spawn Christmas Mob]"}
function pandamium:impl/christmas_mobs/fortress/spawn_location_check_markers


execute unless entity @e[type=marker,tag=location_check,tag=can_summon_here] run return 0
tag @e[type=marker,tag=location_check,limit=1,sort=random,tag=can_summon_here] add spawn_christmas_wither_skeleton

# summon mob
execute as @e[type=marker,tag=location_check,tag=spawn_christmas_wither_skeleton] run function pandamium:utils/get/dimension_id
execute as @e[type=marker,tag=location_check,tag=spawn_christmas_wither_skeleton] run data modify storage pandamium:templates macro.x__y__z__dimension.dimension set from storage pandamium:temp dimension_string_id
execute as @e[type=marker,tag=location_check,tag=spawn_christmas_wither_skeleton] run function pandamium:utils/get/position
execute as @e[type=marker,tag=location_check,tag=spawn_christmas_wither_skeleton] store result storage pandamium:templates macro.x__y__z__dimension.x int 1 run scoreboard players get <x> variable
execute as @e[type=marker,tag=location_check,tag=spawn_christmas_wither_skeleton] store result storage pandamium:templates macro.x__y__z__dimension.y int 1 run scoreboard players get <y> variable
execute as @e[type=marker,tag=location_check,tag=spawn_christmas_wither_skeleton] store result storage pandamium:templates macro.x__y__z__dimension.z int 1 run scoreboard players get <z> variable
execute as @e[type=marker,tag=location_check,tag=spawn_christmas_wither_skeleton] run function pandamium:impl/christmas_mobs/try_summon_naturally/print_debug_message with storage pandamium:templates macro.x__y__z__dimension
execute as @e[type=marker,tag=location_check,tag=spawn_christmas_wither_skeleton] at @s run function pandamium:impl/christmas_mobs/try_summon_naturally/do_summon with storage pandamium:templates macro.entity_type
kill @e[type=marker,tag=location_check]

return 0
