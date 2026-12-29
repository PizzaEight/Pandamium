# Warns that the typed player could not be found.
dialog show @s {type:"minecraft:notice",title:"My Warp",body:{type:"minecraft:plain_message",contents:"That player could not be found.",width:400},action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger warp set -4"}}}
