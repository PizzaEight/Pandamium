#> Arguments: index (supplied through storage)
scoreboard players set <prune_flag> variable 0
$execute unless data storage pandamium:dynamic_triggers:data aliases[$(index)] run return 0
$execute if data storage pandamium:dynamic_triggers:data aliases[$(index)].alias run $execute unless data storage pandamium:dynamic_triggers:data aliases[$(index)].targets[0] run scoreboard players set <prune_flag> variable 1
# prune zero-target aliases (removes their post entry/objective/alias entry, then
# reprocesses the same index, since the list shifts after removal)
$execute if score <prune_flag> variable matches 1 run function pandamium:impl/dynamic_triggers/remove_alias/main with storage pandamium.dynamic_triggers:data aliases[$(index)]
$execute if score <prune_flag> variable matches 1 run function pandamium:impl/dynamic_triggers/refresh/loop with storage pandamium:temp dynamic_refresh
$execute if score <prune_flag> variable matches 1 run return 0
# cycle valid aliases
$execute if data storage pandamium:dynamic_triggers:data aliases[$(index)].alias run $execute if data storage pandamium:dynamic_triggers:data aliases[$(index)].trigger_name run function pandamium:impl/dynamic_triggers/refresh/cycle_one with storage pandamium:temp dynamic_refresh
scoreboard players set <offset> variable 0
$scoreboard players set <offset> variable $(index)
scoreboard players add <offset> variable 1
execute store result storage pandamium:temp dynamic_refresh.index int 1 run scoreboard players get <offset> variable
function pandamium:impl/dynamic_triggers/refresh/loop with storage pandamium:temp dynamic_refresh