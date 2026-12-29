# Builds the Player Warps submenu: warps other players shared with the viewer.
# Each button tooltip = warp description (if any) + gray italic " - owner: <name>".
data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog set value {type:"minecraft:multi_action",title:"Player Warps",external_title:"Player Warps",body:{type:"minecraft:plain_message",contents:"Choose a player warp to teleport to.",width:400},pause:false,after_action:"none",columns:1,exit_action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger warps set -82"}},actions:[]}
execute store result storage pandamium:temp warp.viewer int 1 run scoreboard players get @s id
scoreboard players set <warp.loop> variable 0
execute store result score <warp.count> variable run data get storage pandamium:global player_warps
# init macro index BEFORE the first call: $(index) is snapshotted at call time
execute store result storage pandamium:temp warp.index int 1 run scoreboard players get <warp.loop> variable
function pandamium:triggers/warp/print_menu/append_shared with storage pandamium:temp warp
# Show a notice only when no named warp is shared with the viewer.
execute unless data storage pandamium:local functions."pandamium:triggers/warp/*".dialog.actions[0] run return run function pandamium:triggers/warp/print_menu/no_shared_warps
function pandamium:utils/show_dialog with storage pandamium:local functions."pandamium:triggers/warp/*"
