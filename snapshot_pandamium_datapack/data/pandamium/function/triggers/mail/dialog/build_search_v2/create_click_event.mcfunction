# Port of warp/players/create_click_event — creates a mail-trigger click event and the
# clickable text component. Arguments: action, search, label; optional username/name.
function pandamium:utils/database/click_events/load_new
function pandamium:utils/database/click_events/modify/set_owner/from_self
function pandamium:utils/database/click_events/modify/set_trigger {trigger:"mail"}
$data modify storage pandamium.db.click_events:io selected.entry.data.type set value "$(mail_action_type)"
$data modify storage pandamium.db.click_events:io selected.entry.data.action set value "$(action)"
$data modify storage pandamium.db.click_events:io selected.entry.data.search set value "$(search)"
$data modify storage pandamium.db.click_events:io selected.entry.data.username set value "$(username)"
$data modify storage pandamium.db.click_events:io selected.entry.data.name set value "$(name)"
$data modify storage pandamium:temp warp_players_click_component set value {text:"",color:"aqua",hover_event:{action:"show_text",value:"Click to $(action)"},click_event:{}}
$data modify storage pandamium:temp warp_players_click_component.text set value "$(label)"
data modify storage pandamium:temp warp_players_click_component.click_event set from storage pandamium.db.click_events:io selected.entry.click_event_root.click_event
function pandamium:utils/database/click_events/save
