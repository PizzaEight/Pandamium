# edit home
execute if score @s homes matches ..-1000000 run return run function pandamium:triggers/homes/edit_home
# set next home
execute if score @s homes matches -102 run return run function pandamium:triggers/homes/set_next_home
# Dynamic-root entry/exit codes (mirror triggers/options/run_negative_input and
# triggers/mail): -103..-112 record the invoking menu in homes.dialog_origin
# (1=options, 2=help/all_menus, 3=quick_actions, 4..9=quick_actions/aggressive|
# brown|lazy|playful|weak|worried, 10=guide/options) and open the dialog; -201
# is Close (typed /trigger homes), -202..-211 are Done returns to that menu;
# -213 is the edit-home return (preserve the origin); -214 is the Name Home editor
# Done return to the Editing Home dialog (also preserve the origin). Each code captures the
# homes value in <homes_code> first, since resetting the homes score before the
# conditioned return would make the return never fire (and main rewrites any
# leftover negatives to 1). The reset/enable of the homes score itself is left
# to main after logic returns.
execute store success score <homes_code> variable if score @s homes matches -103
execute if score <homes_code> variable matches 1 run scoreboard players set @s homes.dialog_origin 1
execute if score <homes_code> variable matches 1 run scoreboard players reset @s homes
execute if score <homes_code> variable matches 1 run return run function pandamium:triggers/homes/print_menu/normal/main
execute store success score <homes_code> variable if score @s homes matches -104
execute if score <homes_code> variable matches 1 run scoreboard players set @s homes.dialog_origin 2
execute if score <homes_code> variable matches 1 run scoreboard players reset @s homes
execute if score <homes_code> variable matches 1 run return run function pandamium:triggers/homes/print_menu/normal/main
execute store success score <homes_code> variable if score @s homes matches -105
execute if score <homes_code> variable matches 1 run scoreboard players set @s homes.dialog_origin 3
execute if score <homes_code> variable matches 1 run scoreboard players reset @s homes
execute if score <homes_code> variable matches 1 run return run function pandamium:triggers/homes/print_menu/normal/main
execute store success score <homes_code> variable if score @s homes matches -106
execute if score <homes_code> variable matches 1 run scoreboard players set @s homes.dialog_origin 4
execute if score <homes_code> variable matches 1 run scoreboard players reset @s homes
execute if score <homes_code> variable matches 1 run return run function pandamium:triggers/homes/print_menu/normal/main
execute store success score <homes_code> variable if score @s homes matches -107
execute if score <homes_code> variable matches 1 run scoreboard players set @s homes.dialog_origin 5
execute if score <homes_code> variable matches 1 run scoreboard players reset @s homes
execute if score <homes_code> variable matches 1 run return run function pandamium:triggers/homes/print_menu/normal/main
execute store success score <homes_code> variable if score @s homes matches -108
execute if score <homes_code> variable matches 1 run scoreboard players set @s homes.dialog_origin 6
execute if score <homes_code> variable matches 1 run scoreboard players reset @s homes
execute if score <homes_code> variable matches 1 run return run function pandamium:triggers/homes/print_menu/normal/main
execute store success score <homes_code> variable if score @s homes matches -109
execute if score <homes_code> variable matches 1 run scoreboard players set @s homes.dialog_origin 7
execute if score <homes_code> variable matches 1 run scoreboard players reset @s homes
execute if score <homes_code> variable matches 1 run return run function pandamium:triggers/homes/print_menu/normal/main
execute store success score <homes_code> variable if score @s homes matches -110
execute if score <homes_code> variable matches 1 run scoreboard players set @s homes.dialog_origin 8
execute if score <homes_code> variable matches 1 run scoreboard players reset @s homes
execute if score <homes_code> variable matches 1 run return run function pandamium:triggers/homes/print_menu/normal/main
execute store success score <homes_code> variable if score @s homes matches -111
execute if score <homes_code> variable matches 1 run scoreboard players set @s homes.dialog_origin 9
execute if score <homes_code> variable matches 1 run scoreboard players reset @s homes
execute if score <homes_code> variable matches 1 run return run function pandamium:triggers/homes/print_menu/normal/main
execute store success score <homes_code> variable if score @s homes matches -112
execute if score <homes_code> variable matches 1 run scoreboard players set @s homes.dialog_origin 10
execute if score <homes_code> variable matches 1 run scoreboard players reset @s homes
execute if score <homes_code> variable matches 1 run return run function pandamium:triggers/homes/print_menu/normal/main
execute store success score <homes_code> variable if score @s homes matches -201
execute if score <homes_code> variable matches 1 run scoreboard players reset @s homes.dialog_origin
execute if score <homes_code> variable matches 1 run scoreboard players reset @s homes
execute if score <homes_code> variable matches 1 run return run dialog clear @s
execute store success score <homes_code> variable if score @s homes matches -202
execute if score <homes_code> variable matches 1 run scoreboard players reset @s homes.dialog_origin
execute if score <homes_code> variable matches 1 run scoreboard players reset @s homes
execute if score <homes_code> variable matches 1 run return run dialog show @s pandamium:options
execute store success score <homes_code> variable if score @s homes matches -203
execute if score <homes_code> variable matches 1 run scoreboard players reset @s homes.dialog_origin
execute if score <homes_code> variable matches 1 run scoreboard players reset @s homes
execute if score <homes_code> variable matches 1 run return run dialog show @s pandamium:help/all_menus
execute store success score <homes_code> variable if score @s homes matches -204
execute if score <homes_code> variable matches 1 run scoreboard players reset @s homes.dialog_origin
execute if score <homes_code> variable matches 1 run scoreboard players reset @s homes
execute if score <homes_code> variable matches 1 run return run dialog show @s pandamium:quick_actions
execute store success score <homes_code> variable if score @s homes matches -205
execute if score <homes_code> variable matches 1 run scoreboard players reset @s homes.dialog_origin
execute if score <homes_code> variable matches 1 run scoreboard players reset @s homes
execute if score <homes_code> variable matches 1 run return run dialog show @s pandamium:quick_actions/aggressive
execute store success score <homes_code> variable if score @s homes matches -206
execute if score <homes_code> variable matches 1 run scoreboard players reset @s homes.dialog_origin
execute if score <homes_code> variable matches 1 run scoreboard players reset @s homes
execute if score <homes_code> variable matches 1 run return run dialog show @s pandamium:quick_actions/brown
execute store success score <homes_code> variable if score @s homes matches -207
execute if score <homes_code> variable matches 1 run scoreboard players reset @s homes.dialog_origin
execute if score <homes_code> variable matches 1 run scoreboard players reset @s homes
execute if score <homes_code> variable matches 1 run return run dialog show @s pandamium:quick_actions/lazy
execute store success score <homes_code> variable if score @s homes matches -208
execute if score <homes_code> variable matches 1 run scoreboard players reset @s homes.dialog_origin
execute if score <homes_code> variable matches 1 run scoreboard players reset @s homes
execute if score <homes_code> variable matches 1 run return run dialog show @s pandamium:quick_actions/playful
execute store success score <homes_code> variable if score @s homes matches -209
execute if score <homes_code> variable matches 1 run scoreboard players reset @s homes.dialog_origin
execute if score <homes_code> variable matches 1 run scoreboard players reset @s homes
execute if score <homes_code> variable matches 1 run return run dialog show @s pandamium:quick_actions/weak
execute store success score <homes_code> variable if score @s homes matches -210
execute if score <homes_code> variable matches 1 run scoreboard players reset @s homes.dialog_origin
execute if score <homes_code> variable matches 1 run scoreboard players reset @s homes
execute if score <homes_code> variable matches 1 run return run dialog show @s pandamium:quick_actions/worried
execute store success score <homes_code> variable if score @s homes matches -211
execute if score <homes_code> variable matches 1 run scoreboard players reset @s homes.dialog_origin
execute if score <homes_code> variable matches 1 run scoreboard players reset @s homes
execute if score <homes_code> variable matches 1 run return run dialog show @s pandamium:guide/options
execute store success score <homes_code> variable if score @s homes matches -213
execute if score <homes_code> variable matches 1 run scoreboard players reset @s homes
execute if score <homes_code> variable matches 1 run return run function pandamium:triggers/homes/print_menu/normal/main
# Name Home editor Done (-214, from triggers/namehome/edit/build): back to the Editing Home
# dialog for the session's home, preserving homes.dialog_origin (so that dialog's Done,
# -213, still returns to the invoking menu). Ends the namehome session (target was captured
# into <namehome_home> first); re-entering Name Home re-sets it via edit_home op 5.
execute store success score <homes_code> variable if score @s homes matches -214
execute if score <homes_code> variable matches 1 run execute store result score <namehome_home> variable run scoreboard players get @s namehome.target
execute if score <homes_code> variable matches 1 run scoreboard players reset @s namehome.target
execute if score <homes_code> variable matches 1 run scoreboard players reset @s namehome
execute if score <homes_code> variable matches 1 run scoreboard players reset @s homes
execute if score <homes_code> variable matches 1 if score <namehome_home> variable matches 1.. run execute store result storage pandamium:local functions."pandamium:triggers/homes/*".home int 1 run scoreboard players get <namehome_home> variable
execute if score <homes_code> variable matches 1 if score <namehome_home> variable matches 1.. run return run function pandamium:triggers/homes/edit_dialog with storage pandamium:local functions."pandamium:triggers/homes/*"
execute if score <homes_code> variable matches 1 run return run function pandamium:triggers/homes/print_menu/normal/main
#
execute if score @s homes matches ..-1 run return run tellraw @s [{text:"[Homes]",color:"dark_red"},{text:" That is not a valid option!",color:"red"}]
# print own homes
execute unless predicate pandamium:player/min_staff_perms/moderator run scoreboard players set @s homes 1
# A fresh typed/forced 1 has no menu to return to, so clear any stale origin
# (mirrors triggers/options/main). The -213 edit-home return never reaches here.
execute if score @s homes matches 1 run scoreboard players set @s homes.dialog_origin 0
# Any other homes-1 open also ends a namehome session (the editor's own Done now exits via
# the -214 route above, which handles the session itself; see namehome/main).
execute if score @s homes matches 1 run scoreboard players reset @s namehome.target
execute if score @s homes matches 1 run scoreboard players reset @s namehome
execute if score @s homes matches 1 run return run function pandamium:triggers/homes/print_menu/normal/main
# restrictions
execute if score @s homes matches 2.. unless predicate pandamium:player/min_staff_perms/moderator run return run tellraw @s [{text:"[Homes]",color:"dark_red"},{text:" That is not a valid option!",color:"red"}]
execute if score @s homes matches 1000000.. unless predicate pandamium:player/min_staff_perms/moderator run return run tellraw @s [{text:"[Homes]",color:"dark_red"},{text:" That is not a valid option!",color:"red"}]
execute if score @s homes matches 26000000.. run return run tellraw @s [{text:"[Homes]",color:"dark_red"},{text:" That is not a valid option!",color:"red"}]
# get info
scoreboard players operation <home> variable = @s homes
execute store result storage pandamium:temp arguments.home int 1 run scoreboard players operation <home> variable /= #1000000 constant
scoreboard players operation <user_id> variable = @s homes
execute store result storage pandamium:temp arguments.id int 1 run scoreboard players operation <user_id> variable %= #1000000 constant
# select target's db entry
function pandamium:utils/database/players/load/from_id with storage pandamium:temp arguments
execute unless data storage pandamium.db.players:io selected run return run tellraw @s [{text:"[Homes]",color:"dark_red"},{text:" Could not find a player with ID ",color:"red",extra:[{score:{name:"<user_id>",objective:"variable"}},{text:"!"}]}]
data modify storage pandamium:temp arguments.username set from storage pandamium.db.players:io selected.entry.username
function pandamium:triggers/homes/get_target_display_name with storage pandamium.db.players:io selected.entry
# print target's homes
execute if score @s homes matches 2..999999 run function pandamium:triggers/homes/print_menu/staff/main
# teleport to target's home
execute if score @s homes matches 1000000..25999999 run function pandamium:triggers/homes/teleport_to_target_home/main with storage pandamium:temp arguments
