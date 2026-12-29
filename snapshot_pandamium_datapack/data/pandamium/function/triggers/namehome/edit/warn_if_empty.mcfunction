# Arguments: home. Sets <namehome.warned> when the home name has no text yet.
$execute unless data storage pandamium.db.players:io selected.entry.data.homes.$(home).name[1] run scoreboard players set <namehome.warned> variable 1
execute if score <namehome.warned> variable matches 1 run return run dialog show @s {type:"minecraft:notice",title:"Name Home",body:{type:"minecraft:plain_message",contents:"That line is empty! Type some text before applying a style or color.",width:400},action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger namehome set -3"}}}
