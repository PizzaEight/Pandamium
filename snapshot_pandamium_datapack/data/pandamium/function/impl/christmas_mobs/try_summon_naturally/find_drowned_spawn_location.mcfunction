# Check nearby water locations.
function pandamium:impl/christmas_mobs/try_summon_naturally/spawn_location_check_markers

# If no valid marker remains stop.
execute unless entity @e[type=minecraft:marker,tag=location_check,tag=can_summon_here] run return 0

# Keep one valid marker and remove the others.
execute as @e[type=minecraft:marker,tag=location_check,tag=can_summon_here,limit=1,sort=random] run tag @s add selected_drowned_spawn
kill @e[type=minecraft:marker,tag=location_check,tag=!selected_drowned_spawn]

# Summon the drowned at the selected water position.
data modify storage pandamium:templates macro.entity_type.entity_type set value "minecraft:drowned"
# summon mob
execute as @e[type=marker,tag=location_check,tag=selected_drowned_spawn] run function pandamium:utils/get/dimension_string_id/from_position
execute as @e[type=marker,tag=location_check,tag=selected_drowned_spawn] run data modify storage pandamium:templates macro.x__y__z__dimension.dimension set from storage pandamium:temp dimension_string_id
execute as @e[type=marker,tag=location_check,tag=selected_drowned_spawn] run function pandamium:utils/get/position
execute as @e[type=marker,tag=location_check,tag=selected_drowned_spawn] store result storage pandamium:templates macro.x__y__z__dimension.x int 1 run scoreboard players get <x> variable
execute as @e[type=marker,tag=location_check,tag=selected_drowned_spawn] store result storage pandamium:templates macro.x__y__z__dimension.y int 1 run scoreboard players get <y> variable
execute as @e[type=marker,tag=location_check,tag=selected_drowned_spawn] store result storage pandamium:templates macro.x__y__z__dimension.z int 1 run scoreboard players get <z> variable
execute as @e[type=marker,tag=location_check,tag=selected_drowned_spawn] run function pandamium:impl/christmas_mobs/try_summon_naturally/print_debug_message with storage pandamium:templates macro.x__y__z__dimension
execute as @e[type=marker,tag=location_check,tag=selected_drowned_spawn] at @s run function pandamium:impl/christmas_mobs/try_summon_naturally/do_summon with storage pandamium:templates macro.entity_type
kill @e[type=minecraft:marker,tag=location_check]

return 0