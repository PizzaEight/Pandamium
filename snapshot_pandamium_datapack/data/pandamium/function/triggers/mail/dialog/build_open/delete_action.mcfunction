# Prepares the same Delete This Mail control and click event as the chat menu.
execute store result score <mail_id> variable run data get storage pandamium:temp mail_open_id
function pandamium:utils/database/click_events/load_new
function pandamium:utils/database/click_events/modify/set_owner/from_self
function pandamium:utils/database/click_events/modify/set_trigger {trigger:"mail"}
data modify storage pandamium.db.click_events:io selected.entry.data.type set value "delete_ephemeral_mail"
execute store result storage pandamium.db.click_events:io selected.entry.data.mail_id int 1 run scoreboard players get <mail_id> variable
execute if data storage pandamium:temp mail_open_return_type run data modify storage pandamium.db.click_events:io selected.entry.data.return_type set from storage pandamium:temp mail_open_return_type
execute if data storage pandamium:temp mail_open_return_self run data modify storage pandamium.db.click_events:io selected.entry.data.return_self set from storage pandamium:temp mail_open_return_self
data modify storage pandamium:temp delete_ephemeral_click_event set from storage pandamium.db.click_events:io selected.entry.click_event_root.click_event
function pandamium:utils/database/click_events/save
data modify storage pandamium:temp delete_component set value {text:"[Delete This Mail]",color:"#7AA4BB",hover_event:{action:"show_text",value:[{text:"Click to delete this mail",color:"#7AA4BB"}]}}
data modify storage pandamium:temp delete_component.click_event set from storage pandamium:temp delete_ephemeral_click_event
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[],width:400}
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append from storage pandamium:temp delete_component
