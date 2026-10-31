summon minecraft:marker ~ ~-5 ~16 {Tags:["location_check"]}
summon minecraft:marker ~ ~-5 ~20 {Tags:["location_check"]}
summon minecraft:marker ~ ~-5 ~24 {Tags:["location_check"]}
summon minecraft:marker ~ ~-5 ~28 {Tags:["location_check"]}

summon minecraft:marker ~ ~-5 ~-16 {Tags:["location_check"]}
summon minecraft:marker ~ ~-5 ~-20 {Tags:["location_check"]}
summon minecraft:marker ~ ~-5 ~-24 {Tags:["location_check"]}
summon minecraft:marker ~ ~-5 ~-28 {Tags:["location_check"]}

summon minecraft:marker ~16 ~-5 ~ {Tags:["location_check"]}
summon minecraft:marker ~20 ~-5 ~ {Tags:["location_check"]}
summon minecraft:marker ~24 ~-5 ~ {Tags:["location_check"]}
summon minecraft:marker ~28 ~-5 ~ {Tags:["location_check"]}

summon minecraft:marker ~-16 ~-5 ~ {Tags:["location_check"]}
summon minecraft:marker ~-20 ~-5 ~ {Tags:["location_check"]}
summon minecraft:marker ~-24 ~-5 ~ {Tags:["location_check"]}
summon minecraft:marker ~-28 ~-5 ~ {Tags:["location_check"]}

execute as @e[type=marker,tag=location_check,limit=5,sort=random] at @s positioned ~ ~1 ~ if predicate pandamium:in_water positioned ~ ~ ~ if predicate pandamium:in_water run tag @s add can_summon_here
execute as @e[type=marker,tag=location_check,tag=!can_summon_here] at @s run tp ~ ~2 ~
execute as @e[type=marker,tag=location_check,limit=5,sort=random] at @s positioned ~ ~1 ~ if predicate pandamium:in_water positioned ~ ~ ~ if predicate pandamium:in_water run tag @s add can_summon_here
execute as @e[type=marker,tag=location_check,tag=!can_summon_here] at @s run tp ~ ~2 ~
execute as @e[type=marker,tag=location_check,limit=5,sort=random] at @s positioned ~ ~1 ~ if predicate pandamium:in_water positioned ~ ~ ~ if predicate pandamium:in_water run tag @s add can_summon_here
execute as @e[type=marker,tag=location_check,tag=!can_summon_here] at @s run tp ~ ~2 ~
execute as @e[type=marker,tag=location_check,limit=5,sort=random] at @s positioned ~ ~1 ~ if predicate pandamium:in_water positioned ~ ~ ~ if predicate pandamium:in_water run tag @s add can_summon_here
execute as @e[type=marker,tag=location_check,tag=!can_summon_here] at @s run tp ~ ~2 ~
execute as @e[type=marker,tag=location_check,limit=5,sort=random] at @s positioned ~ ~1 ~ if predicate pandamium:in_water positioned ~ ~ ~ if predicate pandamium:in_water run tag @s add can_summon_here
execute as @e[type=marker,tag=location_check,tag=can_summon_here] at @s if predicate pandamium:in_spawn run tag @s remove can_summon_here
kill @e[type=marker,tag=location_check,tag=!can_summon_here]