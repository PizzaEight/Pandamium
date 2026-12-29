# Builds the main Warps dialog.
# Lists the viewer's warp and server warps. Other players' shared warps live in the Player Warps submenu (trigger warp set 31).
data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog set value {type:"minecraft:multi_action",title:"Warps",external_title:"Warps",body:{type:"minecraft:plain_message",contents:"Choose a warp to teleport to.",width:400},pause:false,after_action:"none",columns:1,exit_action:{label:"Close",action:{type:"minecraft:run_command",command:"trigger warps set -71"}},actions:[]}
# Dynamic exit (mirrors triggers/options/dialog/main_menu): Done returns to the
# menu recorded in warps.dialog_origin (1..10, set by the -61..-70 entry codes in
# triggers/warps/main). Keep the route until this root is exited; the Player
# Warps submenu returns here via the -82 preserve code.
execute if score @s warps.dialog_origin matches 1 run data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.exit_action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger warps set -72"}}
execute if score @s warps.dialog_origin matches 2 run data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.exit_action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger warps set -73"}}
execute if score @s warps.dialog_origin matches 3 run data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.exit_action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger warps set -74"}}
execute if score @s warps.dialog_origin matches 4 run data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.exit_action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger warps set -75"}}
execute if score @s warps.dialog_origin matches 5 run data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.exit_action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger warps set -76"}}
execute if score @s warps.dialog_origin matches 6 run data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.exit_action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger warps set -77"}}
execute if score @s warps.dialog_origin matches 7 run data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.exit_action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger warps set -78"}}
execute if score @s warps.dialog_origin matches 8 run data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.exit_action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger warps set -79"}}
execute if score @s warps.dialog_origin matches 9 run data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.exit_action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger warps set -80"}}
execute if score @s warps.dialog_origin matches 10 run data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.exit_action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger warps set -81"}}
execute store result storage pandamium:temp warp.viewer int 1 run scoreboard players get @s id
scoreboard players set <warp.loop> variable 0
execute store result score <warp.count> variable run data get storage pandamium:global player_warps
# init macro index BEFORE the first call: $(index) is snapshotted at call time
execute store result storage pandamium:temp warp.index int 1 run scoreboard players get <warp.loop> variable
function pandamium:triggers/warp/print_menu/append_owner with storage pandamium:temp warp
execute if predicate pandamium:player/can_create_warp run function pandamium:triggers/warp/print_menu/append_create with storage pandamium:temp warp
data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.actions append value {label:"Spawn",tooltip:"Teleport to the main server spawn",action:{type:"minecraft:run_command",command:"trigger spawn set 1"}}
data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.actions append value {label:"The Nether",tooltip:"Teleport to the Nether spawn",action:{type:"minecraft:run_command",command:"trigger spawn set 2"}}
data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.actions append value {label:"The End",tooltip:"Teleport to the End",action:{type:"minecraft:run_command",command:"trigger spawn set 3"}}
data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.actions append value {label:"Enderman Farm",tooltip:"Teleport to the Enderman farm",action:{type:"minecraft:run_command",command:"trigger enderman_farm"}}
data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.actions append value {label:{text:"Player Warps",color:"gold"},tooltip:"Teleport to a player warp shared with you",action:{type:"minecraft:run_command",command:"trigger warp set 31"}}
function pandamium:utils/show_dialog with storage pandamium:local functions."pandamium:triggers/warp/*"
