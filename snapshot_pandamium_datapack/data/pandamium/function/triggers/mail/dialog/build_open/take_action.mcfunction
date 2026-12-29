# Prepares the same Take Attached Items control and click event as the chat menu.
execute store result score <mail_id> variable run data get storage pandamium:temp mail_open_id
function pandamium:utils/database/click_events/load_new
function pandamium:utils/database/click_events/modify/set_owner/from_self
function pandamium:utils/database/click_events/modify/set_trigger {trigger:"mail"}
data modify storage pandamium.db.click_events:io selected.entry.data.type set value "take_incoming_items"
execute store result storage pandamium.db.click_events:io selected.entry.data.mail_id int 1 run scoreboard players get <mail_id> variable
execute if data storage pandamium:temp mail_open_return_type run data modify storage pandamium.db.click_events:io selected.entry.data.return_type set from storage pandamium:temp mail_open_return_type
execute if data storage pandamium:temp mail_open_return_self run data modify storage pandamium.db.click_events:io selected.entry.data.return_self set from storage pandamium:temp mail_open_return_self
data modify storage pandamium:temp take_incoming_items_click_event_root set from storage pandamium.db.click_events:io selected.entry.click_event_root
function pandamium:utils/database/click_events/save
data modify storage pandamium:temp take_component set value {text:"",click_event:{},extra:[{text:"[Take Attached Items]",color:"blue",hover_event:{action:"show_text",value:[{text:"Click to take the attached items from this mail",color:"blue"}]}}]}
data modify storage pandamium:temp take_component.click_event set from storage pandamium:temp take_incoming_items_click_event_root.click_event
