# Creates a clickable player entry for the Send Mail dialog v2.
# Arguments: id (macro.id.id) - the target player's id
# Self entries are shown but grayed out with no click event (cannot mail yourself).
# Stores a set_receiver_v2 click event and appends the player name to the dialog body.
execute if score @s id = <source_id> variable run return run function pandamium:triggers/mail/dialog/build_compose_v2/entry_self with storage pandamium:templates macro.id
function pandamium:utils/database/click_events/load_new
function pandamium:utils/database/click_events/modify/set_owner/from_self
function pandamium:utils/database/click_events/modify/set_trigger {trigger:"mail"}
data modify storage pandamium.db.click_events:io selected.entry.data.type set value "set_receiver_v2"
# Use the player ID from macro directly
execute store result storage pandamium.db.click_events:io selected.entry.data.id int 1 run data get storage pandamium:templates macro.id.id
data modify storage do:io input set value {selector:"@s"}
function do:text/resolve
data modify storage pandamium:temp display_name set from storage do:io output
data modify storage pandamium.db.click_events:io selected.entry.data.name set from storage pandamium:temp display_name
data modify storage pandamium:temp mail_button set value {text:"[✉+]",color:"blue",hover_event:{action:"show_text",value:[{text:"Click to send mail to\n",color:"blue"},{text:"",color:"blue",bold:true}]},click_event:{}}
data modify storage pandamium:temp mail_button.hover_event.value[1] set from storage pandamium:temp display_name
# Read click event from selected BEFORE save() removes it.
data modify storage pandamium:temp mail_button.click_event set from storage pandamium.db.click_events:io selected.entry.click_event_root.click_event
function pandamium:utils/database/click_events/save
data modify storage pandamium:temp player_component set value {text:" ",color:"white",extra:[]}
data modify storage pandamium:temp player_component.extra append from storage pandamium:temp mail_button
data modify storage pandamium:temp player_component.extra append value {text:" "}
data modify storage pandamium:temp player_component.extra append from storage pandamium:temp display_name
data modify storage pandamium:temp player_component.extra append value {text:" --- ",color:"white"}
$data modify storage pandamium:temp player_component.extra append value {text:"$(id)",color:"green",bold:true}
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:""}],width:400}
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append from storage pandamium:temp player_component
