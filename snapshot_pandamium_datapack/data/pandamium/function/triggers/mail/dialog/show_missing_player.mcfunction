# Dialog counterpart of the chat validation message for an unknown mail receiver ID.
# Arguments: player_id, return_score.
$data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog set value {type:"minecraft:notice",title:"Mail",external_title:"Mail",body:[{type:"minecraft:plain_message",contents:[{text:"[Mail]",color:"dark_red"},{text:" Could not find a player with ID ",color:"red"},{text:"$(player_id)",color:"red"},{text:"!",color:"red"}],width:400}],pause:false,after_action:"none",action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger mail set $(return_score)"}}}
function pandamium:utils/show_dialog with storage pandamium:local functions."pandamium:triggers/mail/*"
