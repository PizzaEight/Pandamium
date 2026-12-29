# Runs as each online player (sorted list): appends one mail-target row to the shared dialog body.
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:"[✉+]",color:"blue",hover_event:{action:"show_text",value:[]},click_event:{action:"run_command",command:""}},{selector:"@s",color:"aqua"}],width:400}
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents[0].hover_event.value append value [{text:"Click to send mail to\n",color:"blue"},{selector:"@s",color:"blue",bold:true}]
function pandamium:utils/database/click_events/load_new
function pandamium:utils/database/click_events/modify/set_owner/from_self
function pandamium:utils/database/click_events/modify/set_trigger {trigger:"mail"}
data modify storage pandamium.db.click_events:io selected.entry.data.type set value "set_receiver"
execute store result storage pandamium.db.click_events:io selected.entry.data.id int 1 run scoreboard players get @s id
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents[0].click_event set from storage pandamium.db.click_events:io selected.entry.click_event_root.click_event
function pandamium:utils/database/click_events/save
