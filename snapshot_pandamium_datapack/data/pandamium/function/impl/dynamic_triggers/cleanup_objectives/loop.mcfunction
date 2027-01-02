#> Arguments: index
$execute unless data storage pandamium.dynamic_triggers:data aliases[$(index)] run return 0
$execute if data storage pandamium.dynamic_triggers:data aliases[$(index)].alias run function pandamium:impl/dynamic_triggers/cleanup_objectives/remove_one with storage pandamium.dynamic_triggers:data aliases[$(index)]
scoreboard players set <offset> variable 0
$scoreboard players set <offset> variable $(index)
scoreboard players add <offset> variable 1
execute store result storage pandamium:temp cleanup_objectives.index int 1 run scoreboard players get <offset> variable
function pandamium:impl/dynamic_triggers/cleanup_objectives/loop with storage pandamium:temp cleanup_objectives