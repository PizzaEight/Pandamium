execute if score @s options matches -100000 run return run dialog show @s pandamium:options
execute if score @s options matches -100011 run scoreboard players set @s options.dialog_origin 1
execute if score @s options matches -100011 run return run function pandamium:triggers/options/dialog/main_menu
execute if score @s options matches -100014 run scoreboard players set @s options.dialog_origin 2
execute if score @s options matches -100014 run return run function pandamium:triggers/options/dialog/main_menu
execute if score @s options matches -100015 run scoreboard players set @s options.dialog_origin 3
execute if score @s options matches -100015 run return run function pandamium:triggers/options/dialog/main_menu
execute if score @s options matches -100016 run scoreboard players set @s options.dialog_origin 4
execute if score @s options matches -100016 run return run function pandamium:triggers/options/dialog/main_menu
execute if score @s options matches -100017 run scoreboard players set @s options.dialog_origin 5
execute if score @s options matches -100017 run return run function pandamium:triggers/options/dialog/main_menu
execute if score @s options matches -100018 run scoreboard players set @s options.dialog_origin 6
execute if score @s options matches -100018 run return run function pandamium:triggers/options/dialog/main_menu
execute if score @s options matches -100019 run scoreboard players set @s options.dialog_origin 7
execute if score @s options matches -100019 run return run function pandamium:triggers/options/dialog/main_menu
execute if score @s options matches -100020 run scoreboard players set @s options.dialog_origin 8
execute if score @s options matches -100020 run return run function pandamium:triggers/options/dialog/main_menu
execute if score @s options matches -100021 run scoreboard players set @s options.dialog_origin 9
execute if score @s options matches -100021 run return run function pandamium:triggers/options/dialog/main_menu
execute if score @s options matches -100022 run scoreboard players set @s options.dialog_origin 10
execute if score @s options matches -100022 run return run function pandamium:triggers/options/dialog/main_menu
execute if score @s options matches -100012 run scoreboard players reset @s options.dialog_origin
execute if score @s options matches -100012 run return run dialog show @s pandamium:options
execute if score @s options matches -100013 run scoreboard players reset @s options.dialog_origin
execute if score @s options matches -100013 run return run dialog clear @s
execute if score @s options matches -100023 run scoreboard players reset @s options.dialog_origin
execute if score @s options matches -100023 run return run dialog show @s pandamium:help/all_menus
execute if score @s options matches -100024 run scoreboard players reset @s options.dialog_origin
execute if score @s options matches -100024 run return run dialog show @s pandamium:quick_actions
execute if score @s options matches -100025 run scoreboard players reset @s options.dialog_origin
execute if score @s options matches -100025 run return run dialog show @s pandamium:quick_actions/aggressive
execute if score @s options matches -100026 run scoreboard players reset @s options.dialog_origin
execute if score @s options matches -100026 run return run dialog show @s pandamium:quick_actions/brown
execute if score @s options matches -100027 run scoreboard players reset @s options.dialog_origin
execute if score @s options matches -100027 run return run dialog show @s pandamium:quick_actions/lazy
execute if score @s options matches -100028 run scoreboard players reset @s options.dialog_origin
execute if score @s options matches -100028 run return run dialog show @s pandamium:quick_actions/playful
execute if score @s options matches -100029 run scoreboard players reset @s options.dialog_origin
execute if score @s options matches -100029 run return run dialog show @s pandamium:quick_actions/weak
execute if score @s options matches -100030 run scoreboard players reset @s options.dialog_origin
execute if score @s options matches -100030 run return run dialog show @s pandamium:quick_actions/worried
execute if score @s options matches -100031 run scoreboard players reset @s options.dialog_origin
execute if score @s options matches -100031 run return run dialog show @s pandamium:guide/options
execute if score @s options matches -100001 run return run function pandamium:triggers/options/dialog/gameplay
execute if score @s options matches -100002 run return run function pandamium:triggers/options/dialog/accessibility
execute if score @s options matches -100003 run return run function pandamium:triggers/options/dialog/privacy
execute if score @s options matches -100004 run return run function pandamium:triggers/options/open_random_quick_action_menu
execute if score @s options matches -100005 run return run function pandamium:triggers/world_info/dialog
execute if score @s options matches -100006 run return run function pandamium:triggers/playtime/dialog/main_menu
execute if score @s options matches -100007 run return run function pandamium:triggers/options/toggle_show_playtime_days
execute if score @s options matches -100008 if score <month> global matches 10 run return run function pandamium:triggers/options/dialog/halloween
execute if score @s options matches -100009 if score <month> global matches 12 run return run function pandamium:triggers/options/dialog/christmas
execute if score @s options matches -100010 run return run function pandamium:triggers/options/dialog/main_menu
execute if score @s options matches -100106..-100101 run return run function pandamium:triggers/options/dialog/gameplay_action
execute if score @s options matches -100206..-100201 run return run function pandamium:triggers/options/dialog/accessibility_action
execute if score @s options matches -100306..-100301 run return run function pandamium:triggers/options/dialog/privacy_action
execute if score @s options matches -100401 run return run function pandamium:triggers/options/dialog/halloween_action
execute if score @s options matches -100501 run return run function pandamium:triggers/options/dialog/christmas_action



execute if score @s options matches -1999999999..-1000000000 run return run function pandamium:triggers/options/read_dialog_inputs/main

scoreboard players set <valid_option> variable 0
execute if score @s options matches -20..-1 unless score @s options matches -11 run scoreboard players set <valid_option> variable 1
execute if score @s options matches -1002..-1001 run scoreboard players set <valid_option> variable 1
execute if score @s options matches -102..-101 if predicate pandamium:player/min_gameplay_perms/elder run scoreboard players set <valid_option> variable 1
execute if score @s options matches -201..-201 if predicate pandamium:player/can_display_supporter_rank run scoreboard players set <valid_option> variable 1
execute if score @s options matches -304..-301 if predicate pandamium:player/min_staff_perms/helper run scoreboard players set <valid_option> variable 1
execute if score @s options matches -403..-401 if predicate pandamium:player/min_staff_perms/moderator run scoreboard players set <valid_option> variable 1
execute if score @s options matches -503..-501 if predicate pandamium:player/min_staff_perms/senior_moderator run scoreboard players set <valid_option> variable 1
execute if score @s options matches -601 if predicate pandamium:player/min_staff_perms/helper run scoreboard players set <valid_option> variable 1
execute if score @s options matches -605..-602 if predicate pandamium:player/min_staff_perms/senior_moderator run scoreboard players set <valid_option> variable 1
execute if score @s options matches -702..-701 if predicate pandamium:player/min_gameplay_perms/supporter run scoreboard players set <valid_option> variable 1
execute if score @s options matches -10001..-10001 if score @s donator_migration_notice matches 1 run scoreboard players set <valid_option> variable 1

execute if score <valid_option> variable matches 0 run return run tellraw @s [{text:"[Options]",color:"dark_red"},{text:" That is not a valid option!",color:"red"}]

# Confirmation Messages
execute if score @s options matches -1001 if score @s disable_keep_inventory matches 1 run scoreboard players set @s options -2
execute if score @s options matches -1001 run tellraw @s [{text:"[Options]",color:"dark_red"},{text:" Are you sure you want to ",color:"red",extra:[{text:"disable ",underlined:true,extra:[{text:"Keep-Inventory",bold:true}]},"? Doing that will cause you to drop all of your items onto the ground when you die. "]},{text:"[✔]",color:"dark_green",hover_event:{action:"show_text",value:[{text:"Click to cycle options for\n",color:"dark_green"},{text:"Keep-Inventory",bold:true}]},click_event:{action:"run_command",command:"trigger options set -2"}}]
execute if score @s options matches -1002 if score @s hide_coordinates matches 1 run scoreboard players set @s options -8
execute if score @s options matches -1002 run tellraw @s [{text:"[Options]",color:"dark_red"},{text:" Are you sure you want to ",color:"red",extra:[{text:"enable ",underlined:true,extra:[{text:"Hide Coordinates",bold:true}]},"? You should only use this option if you are recording or streaming and do not want others to see your position. "]},{text:"[✔]",color:"dark_green",hover_event:{action:"show_text",value:[{text:"Click to cycle options for\n",color:"dark_green"},{text:"Hide Coordinates",bold:true}]},click_event:{action:"run_command",command:"trigger options set -8"}}]

execute if score @s options matches -999..-1 run function pandamium:triggers/options/do_change
execute if score @s options matches -10001..-10001 run function pandamium:triggers/options/do_change
