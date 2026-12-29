execute if score @s vote matches -101 run scoreboard players reset @s vote.dialog_origin
execute if score @s vote matches -101 run return run dialog clear @s
# Dynamic-root entry/exit codes (mirror triggers/options/run_negative_input and
# triggers/mail): -61..-70 record the invoking menu in vote.dialog_origin
# (1=options, 2=help/all_menus, 3=quick_actions, 4..9=quick_actions/aggressive|
# brown|lazy|playful|weak|worried, 10=guide/options) and open the dialog; -71
# is Close (typed /trigger vote), -72..-81 are Done returns to that menu; -82
# is the in-dialog refresh (preserve the origin). All must precede the ..1
# menu catch-all below.
execute if score @s vote matches -61 run scoreboard players set @s vote.dialog_origin 1
execute if score @s vote matches -61 run return run function pandamium:triggers/vote/menu
execute if score @s vote matches -62 run scoreboard players set @s vote.dialog_origin 2
execute if score @s vote matches -62 run return run function pandamium:triggers/vote/menu
execute if score @s vote matches -63 run scoreboard players set @s vote.dialog_origin 3
execute if score @s vote matches -63 run return run function pandamium:triggers/vote/menu
execute if score @s vote matches -64 run scoreboard players set @s vote.dialog_origin 4
execute if score @s vote matches -64 run return run function pandamium:triggers/vote/menu
execute if score @s vote matches -65 run scoreboard players set @s vote.dialog_origin 5
execute if score @s vote matches -65 run return run function pandamium:triggers/vote/menu
execute if score @s vote matches -66 run scoreboard players set @s vote.dialog_origin 6
execute if score @s vote matches -66 run return run function pandamium:triggers/vote/menu
execute if score @s vote matches -67 run scoreboard players set @s vote.dialog_origin 7
execute if score @s vote matches -67 run return run function pandamium:triggers/vote/menu
execute if score @s vote matches -68 run scoreboard players set @s vote.dialog_origin 8
execute if score @s vote matches -68 run return run function pandamium:triggers/vote/menu
execute if score @s vote matches -69 run scoreboard players set @s vote.dialog_origin 9
execute if score @s vote matches -69 run return run function pandamium:triggers/vote/menu
execute if score @s vote matches -70 run scoreboard players set @s vote.dialog_origin 10
execute if score @s vote matches -70 run return run function pandamium:triggers/vote/menu
execute if score @s vote matches -71 run scoreboard players reset @s vote.dialog_origin
execute if score @s vote matches -71 run return run dialog clear @s
execute if score @s vote matches -72 run scoreboard players reset @s vote.dialog_origin
execute if score @s vote matches -72 run return run dialog show @s pandamium:options
execute if score @s vote matches -73 run scoreboard players reset @s vote.dialog_origin
execute if score @s vote matches -73 run return run dialog show @s pandamium:help/all_menus
execute if score @s vote matches -74 run scoreboard players reset @s vote.dialog_origin
execute if score @s vote matches -74 run return run dialog show @s pandamium:quick_actions
execute if score @s vote matches -75 run scoreboard players reset @s vote.dialog_origin
execute if score @s vote matches -75 run return run dialog show @s pandamium:quick_actions/aggressive
execute if score @s vote matches -76 run scoreboard players reset @s vote.dialog_origin
execute if score @s vote matches -76 run return run dialog show @s pandamium:quick_actions/brown
execute if score @s vote matches -77 run scoreboard players reset @s vote.dialog_origin
execute if score @s vote matches -77 run return run dialog show @s pandamium:quick_actions/lazy
execute if score @s vote matches -78 run scoreboard players reset @s vote.dialog_origin
execute if score @s vote matches -78 run return run dialog show @s pandamium:quick_actions/playful
execute if score @s vote matches -79 run scoreboard players reset @s vote.dialog_origin
execute if score @s vote matches -79 run return run dialog show @s pandamium:quick_actions/weak
execute if score @s vote matches -80 run scoreboard players reset @s vote.dialog_origin
execute if score @s vote matches -80 run return run dialog show @s pandamium:quick_actions/worried
execute if score @s vote matches -81 run scoreboard players reset @s vote.dialog_origin
execute if score @s vote matches -81 run return run dialog show @s pandamium:guide/options
execute if score @s vote matches -82 run return run function pandamium:triggers/vote/menu
# menu
execute unless predicate pandamium:player/min_staff_perms/helper run scoreboard players set @s vote 1
# A fresh typed ..1 has no menu to return to, so clear any stale origin
# (mirrors triggers/options/main). Entry/exit/preserve codes returned above.
execute if score @s vote matches ..1 run scoreboard players set @s vote.dialog_origin 0
execute if score @s vote matches ..1 run return run function pandamium:triggers/vote/menu
# inspect player
execute store result storage pandamium:local functions."pandamium:triggers/vote/*".id int 1 run scoreboard players get @s vote
function pandamium:utils/database/players/load/from_id with storage pandamium:local functions."pandamium:triggers/vote/*"
function pandamium:triggers/vote/print_target_votes with storage pandamium.db.players:io selected.entry
