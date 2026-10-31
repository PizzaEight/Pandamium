execute store result score <rng> variable run random value 1..3
execute if score <rng> variable matches 1..2 run data modify storage pandamium:templates macro.entity_type.entity_type set value "minecraft:zombie"
execute if score <rng> variable matches 3 run data modify storage pandamium:templates macro.entity_type.entity_type set value "minecraft:skeleton"

execute positioned as @s if predicate pandamium:in_water if biome ~ ~ ~ #pandamium:spawns_drowneds run data modify storage pandamium:templates macro.entity_type.entity_type set value "minecraft:drowned"
execute positioned as @s if biome ~ ~ ~ #pandamium:spawns_husks if data storage pandamium:templates macro.entity_type{entity_type:"minecraft:zombie"} run data modify storage pandamium:templates macro.entity_type.entity_type set value "minecraft:husk"
execute positioned as @s if biome ~ ~ ~ #pandamium:spawns_husks if data storage pandamium:templates macro.entity_type{entity_type:"minecraft:skeleton"} run data modify storage pandamium:templates macro.entity_type.entity_type set value "minecraft:parched"
execute positioned as @s if biome ~ ~ ~ #pandamium:spawns_bogged if data storage pandamium:templates macro.entity_type{entity_type:"minecraft:skeleton"} run data modify storage pandamium:templates macro.entity_type.entity_type set value "minecraft:bogged"
execute positioned as @s if dimension minecraft:the_nether if data storage pandamium:templates macro.entity_type{entity_type:"minecraft:skeleton"} run data modify storage pandamium:templates macro.entity_type.entity_type set value "minecraft:wither_skeleton"
execute positioned as @s if biome ~ ~ ~ #pandamium:spawns_strays if data storage pandamium:templates macro.entity_type{entity_type:"minecraft:skeleton"} run data modify storage pandamium:templates macro.entity_type.entity_type set value "minecraft:stray"
execute positioned as @s if biome ~ ~ ~ #pandamium:spawns_strays if data storage pandamium:templates macro.entity_type{entity_type:"minecraft:zombie"} run data modify storage pandamium:templates macro.entity_type.entity_type set value "minecraft:frostbite"
# summon mob
function pandamium:utils/get/dimension_string_id/from_position
data modify storage pandamium:templates macro.x__y__z__dimension.dimension set from storage pandamium:temp dimension_string_id
execute positioned as @s run function pandamium:utils/get/position
execute store result storage pandamium:templates macro.x__y__z__dimension.x int 1 run scoreboard players get <x> variable
execute store result storage pandamium:templates macro.x__y__z__dimension.y int 1 run scoreboard players get <y> variable
execute store result storage pandamium:templates macro.x__y__z__dimension.z int 1 run scoreboard players get <z> variable
execute positioned as @s run return run function pandamium:impl/christmas_mobs/try_summon_naturally/do_summon with storage pandamium:templates macro.entity_type
return 1
