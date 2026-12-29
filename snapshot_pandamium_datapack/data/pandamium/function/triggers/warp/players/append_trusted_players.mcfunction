# Loops the trusted list and appends remove buttons.
execute if score <warp.trusted_loop> variable >= <warp.trusted_count> variable run return 0
execute store result storage pandamium:temp warp.index int 1 run scoreboard players get <warp.trusted_loop> variable
$data modify storage pandamium:temp trusted_id set from storage pandamium:temp warp_entry.trusted[$(index)].id
data modify storage pandamium:temp trusted_lookup set value {}
data modify storage pandamium:temp trusted_lookup.id set from storage pandamium:temp trusted_id
function pandamium:utils/database/players/load/from_id with storage pandamium:temp trusted_lookup
# resolve the username now: dialogs do not resolve storage refs, and reusing one key would show the last name on every button
data modify storage pandamium:temp warp_remove_label set value [{text:"Remove ",color:"red"}]
execute if data storage pandamium.db.players:io selected.entry.username run data modify storage pandamium:temp warp_remove_label append value {text:"",color:"white"}
execute if data storage pandamium.db.players:io selected.entry.username run data modify storage pandamium:temp warp_remove_label[-1].text set from storage pandamium.db.players:io selected.entry.username
data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.actions append value {label:"",tooltip:"Remove this player from the trusted list"}
function pandamium:utils/resolve_text_component {text_component:{storage:"pandamium:temp",nbt:"warp_remove_label",interpret:true},write_to:'storage pandamium:local functions."pandamium:triggers/warp/*".dialog.actions[-1].label'}
$data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.actions[-1] merge value {action:{type:"minecraft:show_dialog",dialog:{type:"minecraft:confirmation",title:"Remove Trusted Player",body:{type:"minecraft:plain_message",contents:"Are you sure you want to remove this player from the trusted list?",width:400},after_action:"wait_for_response",yes:{label:{translate:"gui.yes"},tooltip:"Yes, remove this trusted player",action:{type:"minecraft:run_command",command:"trigger warp set -300000$(index)"}},no:{label:{translate:"gui.no"},tooltip:"No, go back",action:{type:"minecraft:run_command",command:"trigger warp set -4"}}}}}
scoreboard players add <warp.trusted_loop> variable 1
# Refresh the macro index before recursion; function arguments are snapshotted at call time.
execute store result storage pandamium:temp warp.index int 1 run scoreboard players get <warp.trusted_loop> variable
function pandamium:triggers/warp/players/append_trusted_players with storage pandamium:temp warp
