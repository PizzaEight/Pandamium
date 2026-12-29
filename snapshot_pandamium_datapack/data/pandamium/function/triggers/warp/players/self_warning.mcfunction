# Warns that the warp owner cannot add themselves as a trusted player.
dialog show @s {type:"minecraft:notice",title:"My Warp",body:{type:"minecraft:plain_message",contents:"You are already the owner of this warp and cannot add yourself as a trusted player.",width:400},action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger warp set -4"}}}
