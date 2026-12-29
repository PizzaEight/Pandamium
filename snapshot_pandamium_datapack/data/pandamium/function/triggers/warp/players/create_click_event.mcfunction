# Arguments: action, search, label; optional name
function pandamium:utils/database/click_events/load_new
function pandamium:utils/database/click_events/modify/set_owner/from_self
function pandamium:utils/database/click_events/modify/set_trigger {trigger:"warp"}
$data modify storage pandamium.db.click_events:io selected.entry.data.action set value "$(action)"
$data modify storage pandamium.db.click_events:io selected.entry.data.search set value "$(search)"
$data modify storage pandamium.db.click_events:io selected.entry.data.name set value "$(name)"
$data modify storage do:io input set value {storage:"pandamium.db.click_events:io",nbt:"selected.entry.click_event_root",interpret:true,color:"aqua",extra:[{text:"$(label)"}],hover_event:{action:"show_text",value:"Click to $(action)"}}
function do:text/resolve
data modify storage pandamium:temp warp_players_click_component set from storage do:io output
data modify storage pandamium:temp warp_players_add_command set from storage pandamium.db.click_events:io selected.entry.click_event_root.click_event.command
function pandamium:utils/database/click_events/save
