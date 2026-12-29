# Processes one trusted player at index 0, appends resolved name to tellraw, removes it, recurses.

execute unless data storage pandamium:temp warp_entry.trusted[0] run return 0

# Resolve trusted player's username
data modify storage pandamium:temp trusted_id set from storage pandamium:temp warp_entry.trusted[0].id
data modify storage pandamium:temp trusted_lookup set value {}
data modify storage pandamium:temp trusted_lookup.id set from storage pandamium:temp trusted_id
function pandamium:utils/database/players/load/from_id with storage pandamium:temp trusted_lookup

# Build component array with username storage reference, then bake it to a string via resolve_text_component
data modify storage pandamium:temp trusted_name_component set value [{storage:"pandamium.db.players:io",nbt:"selected.entry.username",interpret:true,color:"gray"}]
function pandamium:utils/resolve_text_component {text_component:{storage:"pandamium:temp",nbt:"trusted_name_component",interpret:true},write_to:'storage pandamium:temp trusted_username_str'}

# Append entry to tellraw: newline + baked username + space + red [x] removal button
data modify storage pandamium:temp tellraw append value {text:"\n",color:"gray"}
data modify storage pandamium:temp tellraw append from storage pandamium:temp trusted_username_str
data modify storage pandamium:temp tellraw append value {text:" "}
# stage the removal click event (owner + this trusted player's id) and render the red [x]
data modify storage pandamium:temp trusted_click set value {}
data modify storage pandamium:temp trusted_click.owner set from storage pandamium:temp trusted_owner_id
data modify storage pandamium:temp trusted_click.target_id set from storage pandamium:temp trusted_id
function pandamium:triggers/player_info/print_inspection_menu/warp_trusted_remove_click
data modify storage pandamium:temp tellraw append from storage pandamium:temp warp_trusted_x_component

# Remove the processed entry and recurse
data remove storage pandamium:temp warp_entry.trusted[0]
function pandamium:triggers/player_info/print_inspection_menu/warp_trusted_build_entry_plain