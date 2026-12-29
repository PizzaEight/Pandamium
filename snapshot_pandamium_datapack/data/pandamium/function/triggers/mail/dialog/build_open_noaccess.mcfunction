# You are not a receiver or sender of that mail.
scoreboard players set @s font.dialog_active 1
scoreboard players reset @s mail
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog set value {type:"minecraft:notice",title:"Mail",external_title:"Mail",body:[{type:"minecraft:plain_message",contents:[{text:"[Mail]",color:"dark_red"},{text:" You are not a receiver of that mail entry!",color:"red"}],width:400}],pause:false,after_action:"none",action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger mail set -49"}},columns:2}
function pandamium:utils/show_dialog with storage pandamium:local functions."pandamium:triggers/mail/*"
