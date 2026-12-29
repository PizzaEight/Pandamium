# Arguments: owner, path, title, command. Sets <warp.warned> when the field has no text yet.
$execute unless data storage pandamium:global player_warps[{owner:$(owner)}].$(path)[1] run scoreboard players set <warp.warned> variable 1
$execute if score <warp.warned> variable matches 1 run return run dialog show @s {type:"minecraft:notice",title:"$(title)",body:{type:"minecraft:plain_message",contents:"That line is empty! Type some text before applying a style or color.",width:400},action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"$(command)"}}}
