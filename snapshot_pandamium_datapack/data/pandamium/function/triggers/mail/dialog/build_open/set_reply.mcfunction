# Adds a functioning Reply control which opens the normal validated mail preparation flow.
execute store result score <mail_id> variable run data get storage pandamium:temp mail_open_id
function pandamium:utils/database/click_events/load_new
function pandamium:utils/database/click_events/modify/set_owner/from_self
function pandamium:utils/database/click_events/modify/set_trigger {trigger:"mail"}
data modify storage pandamium.db.click_events:io selected.entry.data.type set value "set_receiver_v2"
data modify storage pandamium.db.click_events:io selected.entry.data.id set from storage pandamium.db.mail:io selected.entry.sender.id
data modify storage pandamium.db.click_events:io selected.entry.data.name set from storage pandamium:temp sender_display_name
data modify storage pandamium:temp reply_button set value {text:"[Reply]",color:"blue",hover_event:{action:"show_text",value:[{text:"Click to reply to\n",color:"blue"},{text:"",color:"blue",bold:true}]},click_event:{}}
data modify storage pandamium:temp reply_button.hover_event.value[1] set from storage pandamium:temp sender_display_name
data modify storage pandamium:temp reply_button.click_event set from storage pandamium.db.click_events:io selected.entry.click_event_root.click_event
function pandamium:utils/database/click_events/save
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[],width:400}
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append from storage pandamium:temp reply_button
