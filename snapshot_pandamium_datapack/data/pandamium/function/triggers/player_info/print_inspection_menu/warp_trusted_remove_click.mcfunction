#> Creates the removal click event for one trusted player and renders the red [x] button.
# Plain function (NO macro lines): all inputs are read from `pandamium:temp trusted_click`
# {owner, target_id} at runtime, so this can never fail on macro binding.
# Output: pandamium:temp warp_trusted_x_component (the clickable [x] component).
function pandamium:utils/database/click_events/load_new
function pandamium:utils/database/click_events/modify/set_owner/from_self
function pandamium:utils/database/click_events/modify/set_trigger {trigger:"warp"}
data modify storage pandamium.db.click_events:io selected.entry.data.action set value "trusted_remove"
data modify storage pandamium.db.click_events:io selected.entry.data.owner set from storage pandamium:temp trusted_click.owner
data modify storage pandamium.db.click_events:io selected.entry.data.target_id set from storage pandamium:temp trusted_click.target_id
data modify storage do:io input set value {storage:"pandamium.db.click_events:io",nbt:"selected.entry.click_event_root",interpret:true,color:"dark_red",extra:[{text:"[x]"}],hover_event:{action:"show_text",value:"Click to remove this player from the warp's trusted list"}}
function do:text/resolve
data modify storage pandamium:temp warp_trusted_x_component set from storage do:io output
function pandamium:utils/database/click_events/save
