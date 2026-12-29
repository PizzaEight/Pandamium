# Entry point for the plural `warps` trigger, which opens the Warps menu.
# Dynamic-root codes (mirror triggers/options and triggers/mail): -61..-70 record
# the invoking menu in warps.dialog_origin (1=options, 2=help/all_menus,
# 3=quick_actions, 4..9=quick_actions/aggressive|brown|lazy|playful|weak|worried,
# 10=guide/options) and open the dialog; -71 is Close (typed /trigger warps),
# -72..-81 are Done returns to that menu; -82 is a preserve return (Player Warps submenu
# and the My Warp editor's Done both use it, keeping the current origin). Exits capture the trigger value in <warps_code> first,
# since resetting the warps score before the conditioned return would make the
# return never fire (and a bare return would skip the reset/enable at the end
# of this function, re-dispatching every tick).
execute store success score <warps_code> variable if score @s warps matches -71
execute if score <warps_code> variable matches 1 run scoreboard players reset @s warps.dialog_origin
execute if score <warps_code> variable matches 1 run scoreboard players reset @s warps
execute if score <warps_code> variable matches 1 run scoreboard players enable @s warps
execute if score <warps_code> variable matches 1 run return run dialog clear @s
execute store success score <warps_code> variable if score @s warps matches -72
execute if score <warps_code> variable matches 1 run scoreboard players reset @s warps.dialog_origin
execute if score <warps_code> variable matches 1 run scoreboard players reset @s warps
execute if score <warps_code> variable matches 1 run scoreboard players enable @s warps
execute if score <warps_code> variable matches 1 run return run dialog show @s pandamium:options
execute store success score <warps_code> variable if score @s warps matches -73
execute if score <warps_code> variable matches 1 run scoreboard players reset @s warps.dialog_origin
execute if score <warps_code> variable matches 1 run scoreboard players reset @s warps
execute if score <warps_code> variable matches 1 run scoreboard players enable @s warps
execute if score <warps_code> variable matches 1 run return run dialog show @s pandamium:help/all_menus
execute store success score <warps_code> variable if score @s warps matches -74
execute if score <warps_code> variable matches 1 run scoreboard players reset @s warps.dialog_origin
execute if score <warps_code> variable matches 1 run scoreboard players reset @s warps
execute if score <warps_code> variable matches 1 run scoreboard players enable @s warps
execute if score <warps_code> variable matches 1 run return run dialog show @s pandamium:quick_actions
execute store success score <warps_code> variable if score @s warps matches -75
execute if score <warps_code> variable matches 1 run scoreboard players reset @s warps.dialog_origin
execute if score <warps_code> variable matches 1 run scoreboard players reset @s warps
execute if score <warps_code> variable matches 1 run scoreboard players enable @s warps
execute if score <warps_code> variable matches 1 run return run dialog show @s pandamium:quick_actions/aggressive
execute store success score <warps_code> variable if score @s warps matches -76
execute if score <warps_code> variable matches 1 run scoreboard players reset @s warps.dialog_origin
execute if score <warps_code> variable matches 1 run scoreboard players reset @s warps
execute if score <warps_code> variable matches 1 run scoreboard players enable @s warps
execute if score <warps_code> variable matches 1 run return run dialog show @s pandamium:quick_actions/brown
execute store success score <warps_code> variable if score @s warps matches -77
execute if score <warps_code> variable matches 1 run scoreboard players reset @s warps.dialog_origin
execute if score <warps_code> variable matches 1 run scoreboard players reset @s warps
execute if score <warps_code> variable matches 1 run scoreboard players enable @s warps
execute if score <warps_code> variable matches 1 run return run dialog show @s pandamium:quick_actions/lazy
execute store success score <warps_code> variable if score @s warps matches -78
execute if score <warps_code> variable matches 1 run scoreboard players reset @s warps.dialog_origin
execute if score <warps_code> variable matches 1 run scoreboard players reset @s warps
execute if score <warps_code> variable matches 1 run scoreboard players enable @s warps
execute if score <warps_code> variable matches 1 run return run dialog show @s pandamium:quick_actions/playful
execute store success score <warps_code> variable if score @s warps matches -79
execute if score <warps_code> variable matches 1 run scoreboard players reset @s warps.dialog_origin
execute if score <warps_code> variable matches 1 run scoreboard players reset @s warps
execute if score <warps_code> variable matches 1 run scoreboard players enable @s warps
execute if score <warps_code> variable matches 1 run return run dialog show @s pandamium:quick_actions/weak
execute store success score <warps_code> variable if score @s warps matches -80
execute if score <warps_code> variable matches 1 run scoreboard players reset @s warps.dialog_origin
execute if score <warps_code> variable matches 1 run scoreboard players reset @s warps
execute if score <warps_code> variable matches 1 run scoreboard players enable @s warps
execute if score <warps_code> variable matches 1 run return run dialog show @s pandamium:quick_actions/worried
execute store success score <warps_code> variable if score @s warps matches -81
execute if score <warps_code> variable matches 1 run scoreboard players reset @s warps.dialog_origin
execute if score <warps_code> variable matches 1 run scoreboard players reset @s warps
execute if score <warps_code> variable matches 1 run scoreboard players enable @s warps
execute if score <warps_code> variable matches 1 run return run dialog show @s pandamium:guide/options
# Menu-list entries: record where Warps was opened from, then fall through to the builder.
execute if score @s warps matches -61 run scoreboard players set @s warps.dialog_origin 1
execute if score @s warps matches -62 run scoreboard players set @s warps.dialog_origin 2
execute if score @s warps matches -63 run scoreboard players set @s warps.dialog_origin 3
execute if score @s warps matches -64 run scoreboard players set @s warps.dialog_origin 4
execute if score @s warps matches -65 run scoreboard players set @s warps.dialog_origin 5
execute if score @s warps matches -66 run scoreboard players set @s warps.dialog_origin 6
execute if score @s warps matches -67 run scoreboard players set @s warps.dialog_origin 7
execute if score @s warps matches -68 run scoreboard players set @s warps.dialog_origin 8
execute if score @s warps matches -69 run scoreboard players set @s warps.dialog_origin 9
execute if score @s warps matches -70 run scoreboard players set @s warps.dialog_origin 10
# Anything else (typed /trigger warps, or the -82 submenu preserve return) keeps
# the current behaviour of opening the builder; typed opens clear any stale origin.
execute unless score @s warps matches -70..-61 unless score @s warps matches -82 run scoreboard players set @s warps.dialog_origin 0
function pandamium:triggers/warp/print_menu/main
scoreboard players reset @s warps
scoreboard players enable @s warps
