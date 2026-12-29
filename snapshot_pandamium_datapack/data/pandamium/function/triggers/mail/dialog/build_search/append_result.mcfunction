# arguments: username (macro.mail__result.username)
# Resolves the username to a player id, stores a set_receiver click event, and appends a
# clickable username entry to the dialog body.
$execute store result score <receiver_id> variable run scoreboard players get $(username) id
execute unless score <receiver_id> variable matches 0.. run return 0
function pandamium:utils/database/click_events/load_new
function pandamium:utils/database/click_events/modify/set_owner/from_self
function pandamium:utils/database/click_events/modify/set_trigger {trigger:"mail"}
data modify storage pandamium.db.click_events:io selected.entry.data.type set value "set_receiver"
execute store result storage pandamium.db.click_events:io selected.entry.data.id int 1 run scoreboard players get <receiver_id> variable
$data modify storage pandamium.db.click_events:io selected.entry.data.name set value "$(username)"
function pandamium:utils/database/click_events/save
$data modify storage pandamium:temp result_component set value {text:"$(username)",color:"white"}
data modify storage pandamium:temp result_component.click_event set from storage pandamium.db.click_events:io selected.entry.click_event_root.click_event
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[],width:400}
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append from storage pandamium:temp result_component
