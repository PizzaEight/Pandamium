# Confirmation dialog shown after a mail is sent.
scoreboard players set @s font.dialog_active 1
scoreboard players reset @s mail
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog set value {type:"minecraft:notice",title:"Mail Sent",external_title:"Mail Sent",body:[{type:"minecraft:plain_message",contents:[{text:"Your mail has been sent.",color:"green"}],width:400}],pause:false,after_action:"none",action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger mail set -49"}},columns:2}
function pandamium:utils/show_dialog with storage pandamium:local functions."pandamium:triggers/mail/*"
