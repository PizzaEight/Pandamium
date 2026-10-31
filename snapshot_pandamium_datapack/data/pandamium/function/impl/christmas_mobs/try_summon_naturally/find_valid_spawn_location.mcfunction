# find location
scoreboard players add <i> variable 1
tp @s @p[tag=christmas_mob_target]

# Normal land spawning
spreadplayers ~ ~ 0 28 false @s
execute positioned as @s positioned over motion_blocking_no_leaves run tp @s ~ ~ ~

scoreboard players set <can_summon_here> variable 0
execute positioned as @s if block ~ ~ ~ #pandamium:no_solid_collision if block ~ ~1 ~ #pandamium:no_solid_collision run scoreboard players set <can_summon_here> variable 1

execute positioned as @s if block ~ ~-1 ~ barrier run scoreboard players set <can_summon_here> variable 0
execute positioned as @s if entity @a[distance=..10,limit=1] run scoreboard players set <can_summon_here> variable 0
execute positioned as @s unless entity @a[distance=..32,limit=1] run scoreboard players set <can_summon_here> variable 0
execute positioned as @s if predicate pandamium:in_spawn run scoreboard players set <can_summon_here> variable 0
execute if score <can_summon_here> variable matches 0 unless score <i> variable matches 0..5 run return run function pandamium:impl/christmas_mobs/try_summon_naturally/find_valid_spawn_location

# kill marker
execute positioned as @s if entity @a[distance=..9,limit=1] run return 0
execute positioned as @s unless entity @a[distance=..32,limit=1] run return 0
kill @s

# determine entity type
execute positioned as @s if biome ~ ~ ~ minecraft:mushroom_fields run return 0

execute positioned as @s if biome ~ ~ ~ #pandamium:spawns_husks if data storage pandamium:templates macro.entity_type{entity_type:"minecraft:zombie"} run data modify storage pandamium:templates macro.entity_type.entity_type set value "minecraft:husk"
execute positioned as @s if biome ~ ~ ~ #pandamium:spawns_husks if data storage pandamium:templates macro.entity_type{entity_type:"minecraft:skeleton"} run data modify storage pandamium:templates macro.entity_type.entity_type set value "minecraft:parched"
execute positioned as @s if biome ~ ~ ~ #pandamium:spawns_bogged if data storage pandamium:templates macro.entity_type{entity_type:"minecraft:skeleton"} run data modify storage pandamium:templates macro.entity_type.entity_type set value "minecraft:bogged"
execute positioned as @s if biome ~ ~ ~ #pandamium:spawns_strays if data storage pandamium:templates macro.entity_type{entity_type:"minecraft:skeleton"} run data modify storage pandamium:templates macro.entity_type.entity_type set value "minecraft:stray"
execute positioned as @s if biome ~ ~ ~ #pandamium:spawns_strays if data storage pandamium:templates macro.entity_type{entity_type:"minecraft:zombie"} run data modify storage pandamium:templates macro.entity_type.entity_type set value "minecraft:frostbite"
# summon mob
function pandamium:utils/get/dimension_string_id/from_position
data modify storage pandamium:templates macro.x__y__z__dimension.dimension set from storage pandamium:temp dimension_string_id
execute positioned as @s run function pandamium:utils/get/position
execute store result storage pandamium:templates macro.x__y__z__dimension.x int 1 run scoreboard players get <x> variable
execute store result storage pandamium:templates macro.x__y__z__dimension.y int 1 run scoreboard players get <y> variable
execute store result storage pandamium:templates macro.x__y__z__dimension.z int 1 run scoreboard players get <z> variable
function pandamium:impl/christmas_mobs/try_summon_naturally/print_debug_message with storage pandamium:templates macro.x__y__z__dimension
execute positioned as @s run return run function pandamium:impl/christmas_mobs/try_summon_naturally/do_summon_leader with storage pandamium:templates macro.entity_type
