# arguments: button_type, button_text, button_color — one sender-type/ephemeral button.
# Stores a mail click event for <mail_id> and appends the button to the Modifications line.
function pandamium:utils/database/click_events/load_new
function pandamium:utils/database/click_events/modify/set_owner/from_self
function pandamium:utils/database/click_events/modify/set_trigger {trigger:"mail"}
$data modify storage pandamium.db.click_events:io selected.entry.data.type set value "$(button_type)"
execute store result storage pandamium.db.click_events:io selected.entry.data.mail_id int 1 run scoreboard players get <mail_id> variable
data modify storage pandamium:temp modifier_button set value {text:"",color:"white",click_event:{}}
$data modify storage pandamium:temp modifier_button.text set value "$(button_text)"
$data modify storage pandamium:temp modifier_button.color set value "$(button_color)"
data modify storage pandamium:temp modifier_button.click_event set from storage pandamium.db.click_events:io selected.entry.click_event_root.click_event
function pandamium:utils/database/click_events/save
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[1].contents append value {text:"\n",color:"gray"}
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[1].contents append from storage pandamium:temp modifier_button
