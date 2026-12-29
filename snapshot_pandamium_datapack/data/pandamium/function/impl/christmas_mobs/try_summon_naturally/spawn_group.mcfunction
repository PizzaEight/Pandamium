# Spawn 1–3 Christmas mobs close together
function pandamium:impl/christmas_mobs/initialise_entity 
tag @s add christmas_mob_leader
execute store result score <group_size> variable run random value 1..7
execute store result score <rng> variable run random value 1..3
execute if score <rng> variable matches 1..2 run data modify storage pandamium:templates macro.entity_type.entity_type set value "minecraft:zombie"
execute if score <rng> variable matches 3 run data modify storage pandamium:templates macro.entity_type.entity_type set value "minecraft:skeleton"
execute if score <group_size> variable matches 5..7 summon marker run function pandamium:impl/christmas_mobs/try_summon_naturally/spawn_single
execute store result score <rng> variable run random value 1..3
execute if score <rng> variable matches 1..2 run data modify storage pandamium:templates macro.entity_type.entity_type set value "minecraft:zombie"
execute if score <rng> variable matches 3 run data modify storage pandamium:templates macro.entity_type.entity_type set value "minecraft:skeleton"
execute if score <group_size> variable matches 7 summon marker run function pandamium:impl/christmas_mobs/try_summon_naturally/spawn_single
tag @s remove christmas_mob_leader