tag @s add stray
tag @s remove drowned
tag @s remove zombie
tag @s remove skeleton
tag @s remove frostbite
tag @s remove bogged
tag @s remove wither_skeleton
tag @s remove husk
tag @s remove parched

function pandamium:impl/christmas_mobs/set_head

attribute @s minecraft:scale base set 0.75
attribute @s minecraft:max_health base set 30
data modify entity @s Health set value 30.0f

data modify entity @s drop_chances.head set value 0.0f
data modify entity @s drop_chances.offhand set value 0.0f
data modify entity @s CanPickUpLoot set value 0b
attribute @s minecraft:movement_speed base set 0.245

data modify entity @s DeathLootTable set value "pandamium:entities/christmas_mob"

execute at @s run particle minecraft:freezing ~ ~1 ~ 0.2 0.3 0.2 0 100
execute at @s run playsound minecraft:event.mob_effect.freezing hostile @a[distance=0..12] ~ ~ ~ 1 0.8
