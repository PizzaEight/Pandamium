# arguments: uuid
# check if target exists
$execute unless data storage pandamium.dynamic_triggers:data aliases[{targets:[{uuid:$(uuid)}]}] run return 0
$data modify storage pandamium.dynamic_triggers:data aliases[{targets:[{uuid:$(uuid)}]}].meta.__parent__ set value 1b
data modify storage pandamium:local functions."pandamium:impl/dynamic_triggers/remove_alias_target/main" set from storage pandamium.dynamic_triggers:data aliases[{meta:{__parent__:1b}}]
$data modify storage pandamium:local functions."pandamium:impl/dynamic_triggers/remove_alias_target/main" merge from storage pandamium:local functions."pandamium:impl/dynamic_triggers/remove_alias_target/main".targets[{uuid:$(uuid)}]
# Cycle the alias while it still exists, before removing the target/pruning the alias.
$data modify storage pandamium:temp remove_alias_cycle set value {}
$data modify storage pandamium:temp remove_alias_cycle.alias set from storage pandamium:local functions."pandamium:impl/dynamic_triggers/remove_alias_target/main".alias
$data modify storage pandamium:temp remove_alias_cycle.trigger_name set from storage pandamium:local functions."pandamium:impl/dynamic_triggers/remove_alias_target/main".trigger_name
function pandamium:impl/dynamic_triggers/cycle_objective/main with storage pandamium:temp remove_alias_cycle
function pandamium:impl/dynamic_triggers/remove_alias_target/disable_trigger with storage pandamium:local functions."pandamium:impl/dynamic_triggers/remove_alias_target/main"
# remove from function macro
$function pandamium:impl/dynamic_triggers/remove_alias_target/copy_top_entry with storage pandamium.dynamic_triggers:data macros.main.entries[{uuid:$(uuid)}]
function pandamium:impl/dynamic_triggers/remove_alias_target/delete_top_entry with storage pandamium.dynamic_triggers:data macros.main.entries[-1]
data remove storage pandamium.dynamic_triggers:data macros.main.entries[-1]
# remove target
$data remove storage pandamium.dynamic_triggers:data aliases[{meta:{__parent__:1b}}].targets[{uuid:$(uuid)}]
# update macros.main.upper_bound (CEIL to the next multiple of 10, matching add_alias_target)
execute store result score <total_main> variable store result score <offset> variable if data storage pandamium.dynamic_triggers:data macros.main.entries[]
scoreboard players operation <offset> variable %= #10 constant
execute if score <offset> variable matches 1.. run scoreboard players operation <offset> variable -= #10 constant
execute store result storage pandamium.dynamic_triggers:data macros.main.upper_bound int 1 run scoreboard players operation <total_main> variable -= <offset> variable
# debug info
#tellraw @a[scores={send_extra_debug_info=2..}] {color:"gray",italic:true,text:"[Pandamium: ",extra:["Removed trigger alias target","]"]}
# prune alias is it no longer has targets
execute unless data storage pandamium.dynamic_triggers:data aliases[{meta:{__parent__:1b},targets:[{}]}] run function pandamium:impl/dynamic_triggers/remove_alias/main with storage pandamium.dynamic_triggers:data aliases[{meta:{__parent__:1b}}]
data remove storage pandamium.dynamic_triggers:data aliases[{meta:{__parent__:1b}}].meta.__parent__
