# Loops the trusted list (legacy name editor variant).
execute if score <warp.trusted_loop> variable >= <warp.trusted_count> variable run return 0
execute store result storage pandamium:temp warp.index int 1 run scoreboard players get <warp.trusted_loop> variable
$data modify storage pandamium:temp trusted_id set from storage pandamium:temp warp_entry.trusted[$(index)].id
data modify storage pandamium:temp trusted_lookup set value {}
data modify storage pandamium:temp trusted_lookup.id set from storage pandamium:temp trusted_id
function pandamium:utils/database/players/load/from_id with storage pandamium:temp trusted_lookup
data modify storage pandamium:temp trusted_name set from storage pandamium.db.players:io selected.entry.username
$data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.actions append value {label:["Remove ",{storage:"pandamium:temp",nbt:"trusted_name",interpret:true}],tooltip:"Remove this player from the trusted list",action:{type:"minecraft:show_dialog",dialog:{type:"minecraft:confirmation",title:"Remove Trusted Player",body:{type:"minecraft:plain_message",contents:"Are you sure you want to remove this player from the trusted list?",width:400},after_action:"wait_for_response",yes:{label:{translate:"gui.yes"},action:{type:"minecraft:run_command",command:"trigger warp set -300000$(index)"}},no:{label:{translate:"gui.no"},action:{type:"minecraft:run_command",command:"trigger warp set -67"}}}}}
scoreboard players add <warp.trusted_loop> variable 1
execute store result storage pandamium:temp warp.index int 1 run scoreboard players get <warp.trusted_loop> variable
function pandamium:triggers/warp/players/append_trusted with storage pandamium:temp warp
