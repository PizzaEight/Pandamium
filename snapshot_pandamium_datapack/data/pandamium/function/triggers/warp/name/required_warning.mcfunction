# Warns that a warp name is required before adding players.
dialog show @s {type:"minecraft:notice",title:"My Warp",body:{type:"minecraft:plain_message",contents:"You must add a name before you can add trusted players.",width:400},action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger warp set -4"}}}
