#
tag @s add christmas_mob_target

data modify storage pandamium:templates macro.entity_type.entity_type set value "minecraft:wither_skeleton"

function pandamium:impl/christmas_mobs/fortress/find_valid_spawn_location
tag @s remove christmas_mob_target
#


