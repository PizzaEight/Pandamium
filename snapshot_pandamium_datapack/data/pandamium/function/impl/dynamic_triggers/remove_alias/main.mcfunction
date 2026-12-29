# arguments: alias
# check if target exists (fail only when the alias still HAS targets; note [{}]
# also matches an EMPTY list, so an explicit non-empty check is required)
$execute unless data storage pandamium.dynamic_triggers:data aliases[{alias:"$(alias)"}] run return 0
$execute if data storage pandamium.dynamic_triggers:data aliases[{alias:"$(alias)"}].targets[0] run return 0
# remove from function macro (skip silently when the alias has no post entry,
# e.g. home aliases recreated after a reload wiped macros.post.entries)
$execute if data storage pandamium.dynamic_triggers:data macros.post.entries[{alias:$(alias)}] run function pandamium:impl/dynamic_triggers/remove_alias/copy_top_entry with storage pandamium.dynamic_triggers:data macros.post.entries[{alias:$(alias)}]
$execute if data storage pandamium.dynamic_triggers:data macros.post.entries[{alias:$(alias)}] run function pandamium:impl/dynamic_triggers/remove_alias/delete_top_entry with storage pandamium.dynamic_triggers:data macros.post.entries[-1]
$execute if data storage pandamium.dynamic_triggers:data macros.post.entries[{alias:$(alias)}] run data remove storage pandamium.dynamic_triggers:data macros.post.entries[-1]
# remove target
$data remove storage pandamium.dynamic_triggers:data aliases[{alias:"$(alias)"}]
# remove scoreboard objectives
$scoreboard objectives remove dynamic_trigger_enabled.$(alias)
$scoreboard objectives remove $(alias)
# update macros.post.upper_bound (CEIL to the next multiple of 10, matching add_alias_target)
execute store result score <total_post> variable store result score <offset> variable if data storage pandamium.dynamic_triggers:data macros.post.entries[]
scoreboard players operation <offset> variable %= #10 constant
execute if score <offset> variable matches 1.. run scoreboard players operation <offset> variable -= #10 constant
execute store result storage pandamium.dynamic_triggers:data macros.post.upper_bound int 1 run scoreboard players operation <total_post> variable -= <offset> variable
# debug info
#$tellraw @a[scores={send_extra_debug_info=2..}] {color:"gray",italic:true,text:"[Pandamium: ",extra:[{text:"Removed trigger alias [$(alias)]",font:"uniform"},"]"]}
