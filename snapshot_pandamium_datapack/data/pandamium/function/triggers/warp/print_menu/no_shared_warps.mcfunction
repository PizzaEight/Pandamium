# Warns when the viewer cannot see or use any named shared warp.
dialog show @s {type:"minecraft:notice",title:"Player Warps",body:{type:"minecraft:plain_message",contents:"There are no player warps available to you.",width:400},action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger warps"}}}
