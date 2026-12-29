# Warns that name text is required before adding.
dialog show @s {type:"minecraft:notice",title:"My Warp",body:{type:"minecraft:plain_message",contents:"Enter text in Name before clicking Add.",width:400},action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger warp set -3"}}}
