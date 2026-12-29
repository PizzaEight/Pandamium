# Armour Stand Posing dialog — mirrors the chat print_menu, as a dialog.
# Requirements: shown only when looking at an armour stand (raycast), active toggles (ShowArms,
# Small, etc. — the "blue button" rows) highlighted gold+bold from the target's current NBT.
# Clicks send the same trigger pose set <score> codes as the chat menu, and after_action:"none"
# keeps the dialog open; actions re-run the full pose logic which rebuilds the dialog via
# pandamium:triggers/pose/dialog/build (see logic).
scoreboard players set @s font.dialog_active 1
scoreboard players set @s font.dialog_source 5
# After an edit, logic mirrors the edited target's pose.nbt into pose.dialog_nbt before calling
# build; on first open, open.mcfunction raycasts the target straight into pose.dialog_nbt.
# build just reads the snapshot.
execute unless data storage pandamium:temp pose.dialog_nbt run data modify storage pandamium:temp pose.dialog_nbt set from storage pandamium:temp pose.nbt
# NOTE: multi_action requires a NON-EMPTY actions list; the footer holds the lock controls:
# everyone gets [Lock] (red); helpers+ additionally get [🔓 Unlock] (yellow) next to it.
execute if predicate pandamium:player/min_staff_perms/helper run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog set value {type:"minecraft:multi_action",title:"Armour Stand Posing",external_title:"Armour Stand Posing",body:[],pause:false,after_action:"none",columns:2,exit_action:{label:"Close",action:{type:"minecraft:run_command",command:"trigger pose set -71"}},actions:[{label:{color:red,text:"Lock"},tooltip:"Permanently lock the armour stand (asks for confirmation)",action:{type:"minecraft:run_command",command:"trigger pose set -401"}},{label:{color:yellow,text:"🔓 Unlock"},tooltip:"Staff only: unlock the armour stand",action:{type:"minecraft:run_command",command:"trigger pose set -403"}}]}
execute unless predicate pandamium:player/min_staff_perms/helper run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog set value {type:"minecraft:multi_action",title:"Armour Stand Posing",external_title:"Armour Stand Posing",body:[],pause:false,after_action:"none",columns:2,exit_action:{label:"Close",action:{type:"minecraft:run_command",command:"trigger pose set -71"}},actions:[{label:{color:red,text:"Lock"},tooltip:"Permanently lock the armour stand (asks for confirmation)",action:{type:"minecraft:run_command",command:"trigger pose set -401"}}]}
execute if score @s pose.dialog_origin matches 1 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.exit_action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger pose set -72"}}
# Poses row (plain text, same list as the chat menu — one single text box).
function pandamium:triggers/pose/dialog/pose_rows
# Highlight current pose in bold orange (gold) based on armor stand's as_pose_type scoreboard
# Default (pose_type 1) stays red, don't highlight
# <pose_type> already set by read_target from armor stand's as_pose_type scoreboard
execute if score <pose_type> variable matches 2 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-2].contents[9] merge value {color:"gold",bold:true}
execute if score <pose_type> variable matches 3 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-2].contents[5] merge value {color:"gold",bold:true}
execute if score <pose_type> variable matches 4 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-2].contents[7] merge value {color:"gold",bold:true}
execute if score <pose_type> variable matches 5 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-2].contents[11] merge value {color:"gold",bold:true}
execute if score <pose_type> variable matches 6 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-2].contents[13] merge value {color:"gold",bold:true}
execute if score <pose_type> variable matches 7 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-2].contents[15] merge value {color:"gold",bold:true}
execute if score <pose_type> variable matches 8 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-2].contents[17] merge value {color:"gold",bold:true}
# Line 3 (index 18 is \n)
execute if score <pose_type> variable matches 9 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-2].contents[19] merge value {color:"gold",bold:true}
execute if score <pose_type> variable matches 10 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-2].contents[21] merge value {color:"gold",bold:true}
execute if score <pose_type> variable matches 11 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-2].contents[23] merge value {color:"gold",bold:true}
execute if score <pose_type> variable matches 12 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-2].contents[25] merge value {color:"gold",bold:true}
execute if score <pose_type> variable matches 13 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-2].contents[27] merge value {color:"gold",bold:true}
execute if score <pose_type> variable matches 14 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-2].contents[29] merge value {color:"gold",bold:true}
execute if score <pose_type> variable matches 15 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-2].contents[31] merge value {color:"gold",bold:true}
# Line 4 (index 32 is \n)
execute if score <pose_type> variable matches 16 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-2].contents[33] merge value {color:"gold",bold:true}
execute if score <pose_type> variable matches 17 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-2].contents[35] merge value {color:"gold",bold:true}
execute if score <pose_type> variable matches 18 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-2].contents[37] merge value {color:"gold",bold:true}
execute if score <pose_type> variable matches 19 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-2].contents[39] merge value {color:"gold",bold:true}
execute if score <pose_type> variable matches 20 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-2].contents[41] merge value {color:"gold",bold:true}
execute if score <pose_type> variable matches 21 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-2].contents[43] merge value {color:"gold",bold:true}
execute if score <pose_type> variable matches 22 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-2].contents[45] merge value {color:"gold",bold:true}
# Line 5 (index 46 is \n)
execute if score <pose_type> variable matches 23 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-2].contents[47] merge value {color:"gold",bold:true}
execute if score <pose_type> variable matches 24 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-2].contents[49] merge value {color:"gold",bold:true}
execute if score <pose_type> variable matches 25 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-2].contents[51] merge value {color:"gold",bold:true}
execute if score <pose_type> variable matches 26 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-2].contents[53] merge value {color:"gold",bold:true}
execute if score <pose_type> variable matches 27 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-2].contents[55] merge value {color:"gold",bold:true}
execute if score <pose_type> variable matches 28 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-2].contents[57] merge value {color:"gold",bold:true}
execute if score <pose_type> variable matches 29 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-2].contents[59] merge value {color:"gold",bold:true}
# Line 6 (index 60 is \n)
execute if score <pose_type> variable matches 30 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-2].contents[61] merge value {color:"gold",bold:true}
execute if score <pose_type> variable matches 31 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-2].contents[63] merge value {color:"gold",bold:true}
execute if score <pose_type> variable matches 32 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-2].contents[65] merge value {color:"gold",bold:true}
execute if score <pose_type> variable matches 33 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-2].contents[67] merge value {color:"gold",bold:true}
execute if score <pose_type> variable matches 34 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-2].contents[69] merge value {color:"gold",bold:true}
execute if score <pose_type> variable matches 35 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-2].contents[71] merge value {color:"gold",bold:true}
execute if score <pose_type> variable matches 36 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-2].contents[73] merge value {color:"gold",bold:true}
# Line 7 (index 74 is \n)
execute if score <pose_type> variable matches 37 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-2].contents[75] merge value {color:"gold",bold:true}
execute if score <pose_type> variable matches 38 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-2].contents[77] merge value {color:"gold",bold:true}
execute if score <pose_type> variable matches 39 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-2].contents[79] merge value {color:"gold",bold:true}
execute if score <pose_type> variable matches 40 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-2].contents[81] merge value {color:"gold",bold:true}
execute if score <pose_type> variable matches 41 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-2].contents[83] merge value {color:"gold",bold:true}
execute if score <pose_type> variable matches 42 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-2].contents[85] merge value {color:"gold",bold:true}
execute if score <pose_type> variable matches 43 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-2].contents[87] merge value {color:"gold",bold:true}
# Line 8 (index 88 is \n)
execute if score <pose_type> variable matches 44 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-2].contents[89] merge value {color:"gold",bold:true}
execute if score <pose_type> variable matches 45 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-2].contents[91] merge value {color:"gold",bold:true}
execute if score <head_pose_type> variable matches 1 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-1].contents[3] merge value {color:"gold",bold:true}
execute if score <head_pose_type> variable matches 2 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-1].contents[5] merge value {color:"gold",bold:true}
execute if score <head_pose_type> variable matches 3 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-1].contents[7] merge value {color:"gold",bold:true}
execute if score <head_pose_type> variable matches 4 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-1].contents[9] merge value {color:"gold",bold:true}
execute if score <head_pose_type> variable matches 5 run data modify storage pandamium:local functions."pandamium:triggers/pose/*".dialog.body[-1].contents[11] merge value {color:"gold",bold:true}
# Modifications: ONE text box containing the toggles (gold-highlighted when active) and the
# Mirror/Face You/Swap Head/Swap Off Hand/Lock plain-text buttons, as in the chat menu.
function pandamium:triggers/pose/dialog/toggle_rows
function pandamium:utils/show_dialog with storage pandamium:local functions."pandamium:triggers/pose/*"
