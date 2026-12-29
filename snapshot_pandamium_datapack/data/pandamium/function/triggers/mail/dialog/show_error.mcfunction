# Dialog counterpart of the chat [Mail] error line.
# Arguments: message, return_score (mail trigger value to run after Done).
$data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog set value {type:"minecraft:notice",title:"Mail",external_title:"Mail",body:[{type:"minecraft:plain_message",contents:[{text:"[Mail]",color:"dark_red"},{text:" $(message)",color:"red"}],width:400}],pause:false,after_action:"none",action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger mail set $(return_score)"}}}
function pandamium:utils/show_dialog with storage pandamium:local functions."pandamium:triggers/mail/*"
