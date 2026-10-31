#> Christmas mob spawning loop.
# Runs on a random timer (see pandamium:impl/christmas_mobs/schedule_next_attempt) all year round, but
# it only spawns anything during December and only if christmas mobs have not been disabled
# server-wide (see the "Christmas Mobs" server option). Players can also opt out of christmas mobs
# themselves with the "Christmas Mobs" gameplay option.
# Reschedule (25s, +/- a bit, so that the work is spread out over multiple ticks)
execute store result storage pandamium:templates macro.value.value int 1 run random value 400..600
function pandamium:impl/christmas_mobs/schedule_next_attempt with storage pandamium:templates macro.value
execute if score <mob_count> global >= <mob_limit> global run return 0
execute unless score <month> global matches 12 run return 0
execute if score <disable_christmas_mobs> global matches 1 run return 0
# player in a fortress gets a chance every attempt
execute as @a[scores={idle.time=..1},gamemode=!spectator,predicate=!pandamium:in_spawn,predicate=pandamium:in_fortress,predicate=!pandamium:player/is_hidden] at @s unless score @s optn.disable_christmas_mobs matches 1 run function pandamium:impl/christmas_mobs/fortress/main

# Overworld spawns, at night only, for players who have not opted out of christmas mobs
execute in minecraft:overworld if predicate pandamium:environment/can_spawn_phantoms as @a[scores={idle.time=..1},gamemode=!spectator,predicate=!pandamium:in_spawn,predicate=pandamium:in_dimension/overworld,predicate=!pandamium:player/is_hidden,predicate=pandamium:player/is_above_ground] at @s unless biome ~ ~ ~ #pandamium:spawns_drowneds unless score @s optn.disable_christmas_mobs matches 1 run return run function pandamium:impl/christmas_mobs/try_summon_naturally/main
execute in minecraft:overworld if predicate pandamium:environment/can_spawn_phantoms as @a[scores={idle.time=..1},gamemode=!spectator,predicate=!pandamium:in_spawn,predicate=pandamium:in_dimension/overworld,predicate=!pandamium:player/is_hidden] at @s if biome ~ ~ ~ #pandamium:spawns_drowneds unless score @s optn.disable_christmas_mobs matches 1 run function pandamium:impl/christmas_mobs/try_summon_naturally/main
