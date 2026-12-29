# Message-and-title editor dialog (item_font style): a Title textbox + a Message textbox + Apply.
# Needs <mail_id> variable set and the mail loaded into mail:io selected.
scoreboard players set @s font.dialog_active 1
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog set value {type:"minecraft:multi_action",title:"Mail Message",external_title:"Mail Message",body:[{type:"minecraft:plain_message",contents:[{text:"Set the title and message, then click Save.",color:"gray"}],width:400}],pause:false,after_action:"none",exit_action:{label:{translate:"gui.done"},action:{type:"minecraft:dynamic/custom",id:"pandamium:run_function",additions:{command:"pandamium:triggers/mail/dialog/message_editor/apply"}}},columns:2,inputs:[{type:"minecraft:text",key:"title",label:"Title",width:350,max_length:64},{type:"minecraft:text",key:"text",label:"Message",width:350,max_length:400}],actions:[{label:"[Save Message]",tooltip:"Save this title and message to the mail",action:{type:"minecraft:dynamic/custom",id:"pandamium:run_function",additions:{command:"pandamium:triggers/mail/dialog/message_editor/apply"}}}]}
# prefill from the existing entry
execute store success score <has_message> variable if data storage pandamium.db.mail:io selected.entry.data.message
execute if score <has_message> variable matches 1 run data modify storage do:io input set from storage pandamium.db.mail:io selected.entry.data.message
execute if score <has_message> variable matches 1 run function do:text/flatten
execute if score <has_message> variable matches 1 if data storage do:io output run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.inputs[1].initial set from storage do:io output
execute if data storage pandamium.db.mail:io selected.entry.data.title run data modify storage do:io input set from storage pandamium.db.mail:io selected.entry.data.title
execute if data storage pandamium.db.mail:io selected.entry.data.title run function do:text/flatten
execute if data storage pandamium.db.mail:io selected.entry.data.title if data storage do:io output run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.inputs[0].initial set from storage do:io output
function pandamium:utils/show_dialog with storage pandamium:local functions."pandamium:triggers/mail/*"
