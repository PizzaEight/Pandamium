# Each eligible player independently rolls for a Christmas mob group.
# Each successful roll spawns 1–3 mobs.
# The random spawn chance is 15% per execution, or 7.5% for players who set the Christmas Mobs
# gameplay option to "Decreased"
execute if score @s optn.disable_christmas_mobs matches 2 unless predicate pandamium:075_pct run return run tellraw @a[scores={send_extra_debug_info=2..}] {italic:true,color:gray,text:"[Pandamium: RNG Failed to spawn Christmas Mob]"}
execute unless score @s optn.disable_christmas_mobs matches 2 unless predicate pandamium:15_pct run return run tellraw @a[scores={send_extra_debug_info=2..}] {italic:true,color:gray,text:"[Pandamium: RNG Failed to spawn Christmas Mob]"}
tag @s add christmas_mob_target
execute store result score <rng> variable run random value 1..3
execute if score <rng> variable matches 1..2 run data modify storage pandamium:templates macro.entity_type.entity_type set value "minecraft:zombie"
execute if score <rng> variable matches 3 run data modify storage pandamium:templates macro.entity_type.entity_type set value "minecraft:skeleton"
scoreboard players set <i> variable 0
execute unless biome ~ ~ ~ #pandamium:spawns_drowneds summon marker run function pandamium:impl/christmas_mobs/try_summon_naturally/find_valid_spawn_location
execute if biome ~ ~ ~ #pandamium:spawns_drowneds run function pandamium:impl/christmas_mobs/try_summon_naturally/find_drowned_spawn_location
tag @s remove christmas_mob_target