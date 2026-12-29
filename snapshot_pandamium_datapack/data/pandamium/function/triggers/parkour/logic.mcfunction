execute if score @s jailed matches 1.. run return run tellraw @s [{text:"[Parkour]",color:"dark_red"},{text:" You cannot use this trigger in jail!",color:"red"}]
# Dynamic-root entry/exit codes (mirror triggers/options/run_negative_input and
# triggers/mail): -106..-115 record the invoking menu in parkour.dialog_origin
# (1=options, 2=help/all_menus, 3=quick_actions, 4..9=quick_actions/aggressive|
# brown|lazy|playful|weak|worried, 10=guide/options) and open the dialog; -301
# is Close (typed /trigger parkour), -302..-311 are Done returns to that menu;
# -313 is the More Info Back return (preserve the origin, like -201/-202 below).
execute if score @s parkour matches -106 run scoreboard players set @s parkour.dialog_origin 1
execute if score @s parkour matches -106 run return run function pandamium:triggers/parkour/dialog/main_menu
execute if score @s parkour matches -107 run scoreboard players set @s parkour.dialog_origin 2
execute if score @s parkour matches -107 run return run function pandamium:triggers/parkour/dialog/main_menu
execute if score @s parkour matches -108 run scoreboard players set @s parkour.dialog_origin 3
execute if score @s parkour matches -108 run return run function pandamium:triggers/parkour/dialog/main_menu
execute if score @s parkour matches -109 run scoreboard players set @s parkour.dialog_origin 4
execute if score @s parkour matches -109 run return run function pandamium:triggers/parkour/dialog/main_menu
execute if score @s parkour matches -110 run scoreboard players set @s parkour.dialog_origin 5
execute if score @s parkour matches -110 run return run function pandamium:triggers/parkour/dialog/main_menu
execute if score @s parkour matches -111 run scoreboard players set @s parkour.dialog_origin 6
execute if score @s parkour matches -111 run return run function pandamium:triggers/parkour/dialog/main_menu
execute if score @s parkour matches -112 run scoreboard players set @s parkour.dialog_origin 7
execute if score @s parkour matches -112 run return run function pandamium:triggers/parkour/dialog/main_menu
execute if score @s parkour matches -113 run scoreboard players set @s parkour.dialog_origin 8
execute if score @s parkour matches -113 run return run function pandamium:triggers/parkour/dialog/main_menu
execute if score @s parkour matches -114 run scoreboard players set @s parkour.dialog_origin 9
execute if score @s parkour matches -114 run return run function pandamium:triggers/parkour/dialog/main_menu
execute if score @s parkour matches -115 run scoreboard players set @s parkour.dialog_origin 10
execute if score @s parkour matches -115 run return run function pandamium:triggers/parkour/dialog/main_menu
execute if score @s parkour matches -301 run scoreboard players reset @s parkour.dialog_origin
execute if score @s parkour matches -301 run return run dialog clear @s
execute if score @s parkour matches -302 run scoreboard players reset @s parkour.dialog_origin
execute if score @s parkour matches -302 run return run dialog show @s pandamium:options
execute if score @s parkour matches -303 run scoreboard players reset @s parkour.dialog_origin
execute if score @s parkour matches -303 run return run dialog show @s pandamium:help/all_menus
execute if score @s parkour matches -304 run scoreboard players reset @s parkour.dialog_origin
execute if score @s parkour matches -304 run return run dialog show @s pandamium:quick_actions
execute if score @s parkour matches -305 run scoreboard players reset @s parkour.dialog_origin
execute if score @s parkour matches -305 run return run dialog show @s pandamium:quick_actions/aggressive
execute if score @s parkour matches -306 run scoreboard players reset @s parkour.dialog_origin
execute if score @s parkour matches -306 run return run dialog show @s pandamium:quick_actions/brown
execute if score @s parkour matches -307 run scoreboard players reset @s parkour.dialog_origin
execute if score @s parkour matches -307 run return run dialog show @s pandamium:quick_actions/lazy
execute if score @s parkour matches -308 run scoreboard players reset @s parkour.dialog_origin
execute if score @s parkour matches -308 run return run dialog show @s pandamium:quick_actions/playful
execute if score @s parkour matches -309 run scoreboard players reset @s parkour.dialog_origin
execute if score @s parkour matches -309 run return run dialog show @s pandamium:quick_actions/weak
execute if score @s parkour matches -310 run scoreboard players reset @s parkour.dialog_origin
execute if score @s parkour matches -310 run return run dialog show @s pandamium:quick_actions/worried
execute if score @s parkour matches -311 run scoreboard players reset @s parkour.dialog_origin
execute if score @s parkour matches -311 run return run dialog show @s pandamium:guide/options
execute if score @s parkour matches -313 run return run function pandamium:triggers/parkour/dialog/main_menu
execute if score @s parkour matches 1.. if score @s parkour.checkpoint matches 0.. run return run function pandamium:triggers/parkour/print_actions_menu
# A fresh typed 1.. (dialog route only; the in-run actions menu above and the
# chat courses menu (2) do not reset) clears any stale origin (mirrors
# triggers/options/main). -201/-202/-313 rebuilds never reach this line.
execute if score @s parkour matches 1.. unless score @s parkour matches 2 run scoreboard players set @s parkour.dialog_origin 0
execute if score @s parkour matches 1.. unless score @s parkour matches 2 run return run function pandamium:triggers/parkour/dialog/main_menu
execute if score @s parkour matches 2 run return run function pandamium:triggers/parkour/print_courses_menu
execute if score @s parkour matches -1 if score @s parkour.checkpoint matches 0.. run return run function pandamium:impl/parkour/actions/return_to_last_checkpoint
execute if score @s parkour matches -103 in pandamium:hub positioned -292.5 126.00 150.75 rotated 180 16 run return run function pandamium:utils/teleport/here/from_source {source:"parkour course_3 tp_to_start"}
execute if score @s parkour matches -104 in pandamium:hub positioned -300.5 136 197.0 rotated 0 0 run return run function pandamium:utils/teleport/here/from_source {source:"parkour course_4 tp_to_start"}
execute if score @s parkour matches -105 run return run function pandamium:triggers/parkour/dialog/more_info
# options (only reachable from the parkour dialog, so they reprint the dialog instead of chat)
execute if score @s parkour matches -201 store success score @s hide_parkour_timer unless score @s hide_parkour_timer matches 1
execute if score @s parkour matches -201 run scoreboard players reset @s[scores={hide_parkour_timer=0}] hide_parkour_timer
execute if score @s parkour matches -201 run return run function pandamium:triggers/parkour/dialog/main_menu
execute if score @s parkour matches -202 if score @s parkour.checkpoint matches 0.. run return run dialog show @s {type:"minecraft:notice",title:"Parkour",body:{type:"minecraft:plain_message",contents:"You may not change this option during a run!",width:400},action:{label:{translate:"gui.done"},action:{type:"run_command",command:"trigger parkour set 1"}}}
execute if score @s parkour matches -202 store success score @s optn.parkour.restart_on_fall unless score @s optn.parkour.restart_on_fall matches 1
execute if score @s parkour matches -202 run return run function pandamium:triggers/parkour/dialog/main_menu
# else
tellraw @s [{text:"[Parkour]",color:"dark_red"},{text:" That is not a valid option",color:"red"}]
