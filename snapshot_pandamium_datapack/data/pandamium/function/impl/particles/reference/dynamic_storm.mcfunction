execute unless predicate pandamium:environment/is_raining unless biome ~ ~ ~ #minecraft:is_nether unless biome ~ ~ ~ #minecraft:is_end run function pandamium:impl/particles/reference/cloud
execute unless biome ~ ~ ~ #minecraft:is_nether unless biome ~ ~ ~ #minecraft:is_end if predicate pandamium:environment/is_raining unless predicate pandamium:environment/is_raining_and_thundering run particle minecraft:dust{color:[0.514f,0.490f,0.490f],scale:3f} ~ ~3.2 ~ .6 .1 .6 0 25
execute unless biome ~ ~ ~ #pandamium:snow unless biome ~ ~ ~ #pandamium:no_rain unless biome ~ ~ ~ #minecraft:is_nether unless biome ~ ~ ~ #minecraft:is_end if predicate pandamium:environment/is_raining run particle falling_water ~ ~3 ~ .5 0.2 .5 0 8
execute unless biome ~ ~ ~ #minecraft:is_nether unless biome ~ ~ ~ #minecraft:is_end if predicate pandamium:environment/is_raining_and_thundering run function pandamium:impl/particles/reference/thunder_storm



execute if biome ~ ~ ~ #minecraft:is_nether run function pandamium:impl/particles/reference/lava_storm
execute if biome ~ ~ ~ #minecraft:is_end run function pandamium:impl/particles/reference/purple_storm

execute if predicate pandamium:environment/is_raining if biome ~ ~ ~ #pandamium:snow run particle minecraft:snowflake ~ ~3.2 ~ 0.5 0 0.5 0 2
execute if predicate pandamium:environment/is_raining if biome ~ ~ ~ #pandamium:snow run particle minecraft:freezing ~ ~2.6 ~ .5 0 .5 .001 1