# Dialog counterpart of the chat "Deleted draft! [Main Menu]" confirmation.
scoreboard players set @s font.dialog_active 1
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog set value {type:"minecraft:notice",title:"Mail",external_title:"Mail",body:[{type:"minecraft:plain_message",contents:[{text:"Deleted draft!",color:"green"}],width:400}],pause:false,after_action:"none",action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger mail set -49"}}}
function pandamium:utils/show_dialog with storage pandamium:local functions."pandamium:triggers/mail/*"
