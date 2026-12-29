# fail if disabled
execute if score <disable_tpa> global matches 1 run return run tellraw @s [{text:"[TPA]",color:"dark_red"},{text:" TPA is currently disabled!",color:"red"}]
# fail if jailed
execute if score @s jailed matches 1.. run return run tellraw @s [{text:"[TPA]",color:"dark_red"},{text:" You cannot use this trigger in jail!",color:"red"}]
# Dynamic-root entry/exit codes (mirror triggers/options/run_negative_input and
# triggers/mail): -105..-114 record the invoking menu in tpa.dialog_origin
# (1=options, 2=help/all_menus, 3=quick_actions, 4..9=quick_actions/aggressive|
# brown|lazy|playful|weak|worried, 10=guide/options) and open the dialog; -201
# is Close (typed /trigger tpa), -202..-211 are Done returns to that menu; -213
# is the in-dialog refresh (preserve the origin). (-101 was the old stationary
# exit; the builder no longer emits it.)
execute if score @s tpa matches -105 run scoreboard players set @s tpa.dialog_origin 1
execute if score @s tpa matches -105 run return run function pandamium:triggers/tpa/print_menu/main
execute if score @s tpa matches -106 run scoreboard players set @s tpa.dialog_origin 2
execute if score @s tpa matches -106 run return run function pandamium:triggers/tpa/print_menu/main
execute if score @s tpa matches -107 run scoreboard players set @s tpa.dialog_origin 3
execute if score @s tpa matches -107 run return run function pandamium:triggers/tpa/print_menu/main
execute if score @s tpa matches -108 run scoreboard players set @s tpa.dialog_origin 4
execute if score @s tpa matches -108 run return run function pandamium:triggers/tpa/print_menu/main
execute if score @s tpa matches -109 run scoreboard players set @s tpa.dialog_origin 5
execute if score @s tpa matches -109 run return run function pandamium:triggers/tpa/print_menu/main
execute if score @s tpa matches -110 run scoreboard players set @s tpa.dialog_origin 6
execute if score @s tpa matches -110 run return run function pandamium:triggers/tpa/print_menu/main
execute if score @s tpa matches -111 run scoreboard players set @s tpa.dialog_origin 7
execute if score @s tpa matches -111 run return run function pandamium:triggers/tpa/print_menu/main
execute if score @s tpa matches -112 run scoreboard players set @s tpa.dialog_origin 8
execute if score @s tpa matches -112 run return run function pandamium:triggers/tpa/print_menu/main
execute if score @s tpa matches -113 run scoreboard players set @s tpa.dialog_origin 9
execute if score @s tpa matches -113 run return run function pandamium:triggers/tpa/print_menu/main
execute if score @s tpa matches -114 run scoreboard players set @s tpa.dialog_origin 10
execute if score @s tpa matches -114 run return run function pandamium:triggers/tpa/print_menu/main
execute if score @s tpa matches -201 run scoreboard players reset @s tpa.dialog_origin
execute if score @s tpa matches -201 run return run dialog clear @s
execute if score @s tpa matches -202 run scoreboard players reset @s tpa.dialog_origin
execute if score @s tpa matches -202 run return run dialog show @s pandamium:options
execute if score @s tpa matches -203 run scoreboard players reset @s tpa.dialog_origin
execute if score @s tpa matches -203 run return run dialog show @s pandamium:help/all_menus
execute if score @s tpa matches -204 run scoreboard players reset @s tpa.dialog_origin
execute if score @s tpa matches -204 run return run dialog show @s pandamium:quick_actions
execute if score @s tpa matches -205 run scoreboard players reset @s tpa.dialog_origin
execute if score @s tpa matches -205 run return run dialog show @s pandamium:quick_actions/aggressive
execute if score @s tpa matches -206 run scoreboard players reset @s tpa.dialog_origin
execute if score @s tpa matches -206 run return run dialog show @s pandamium:quick_actions/brown
execute if score @s tpa matches -207 run scoreboard players reset @s tpa.dialog_origin
execute if score @s tpa matches -207 run return run dialog show @s pandamium:quick_actions/lazy
execute if score @s tpa matches -208 run scoreboard players reset @s tpa.dialog_origin
execute if score @s tpa matches -208 run return run dialog show @s pandamium:quick_actions/playful
execute if score @s tpa matches -209 run scoreboard players reset @s tpa.dialog_origin
execute if score @s tpa matches -209 run return run dialog show @s pandamium:quick_actions/weak
execute if score @s tpa matches -210 run scoreboard players reset @s tpa.dialog_origin
execute if score @s tpa matches -210 run return run dialog show @s pandamium:quick_actions/worried
execute if score @s tpa matches -211 run scoreboard players reset @s tpa.dialog_origin
execute if score @s tpa matches -211 run return run dialog show @s pandamium:guide/options
execute if score @s tpa matches -213 run return run function pandamium:triggers/tpa/print_menu/main
# menu (typed: clear any stale origin, mirroring triggers/options/main)
execute if score @s tpa matches 1 run scoreboard players set @s tpa.dialog_origin 0
execute if score @s tpa matches 1 run return run function pandamium:triggers/tpa/print_menu/main
# send request
execute if score @s tpa matches 2.. run return run function pandamium:impl/tpa/send_request/main
# interact with requests
execute if score @s tpa matches -1 run return run function pandamium:impl/tpa/accept_incoming_request/main
execute if score @s tpa matches -102 run return run function pandamium:impl/tpa/accept_incoming_request/main
execute if score @s tpa matches -2 run return run function pandamium:impl/tpa/deny_incoming_request/main
execute if score @s tpa matches -103 run return run function pandamium:impl/tpa/deny_incoming_request/main
execute if score @s tpa matches -3 run return run function pandamium:impl/tpa/cancel_outgoing_request/main
execute if score @s tpa matches -104 run return run function pandamium:impl/tpa/cancel_outgoing_request/main
execute if score @s tpa matches ..-4 run return run tellraw @s [{text:"[TPA]",color:"dark_red"},{text:" That is not a valid option!",color:"red"}]
# else
tellraw @s [{text:"[TPA]",color:"dark_red"},{text:" Something went wrong! Please yell at James about it.",color:"red"}]
