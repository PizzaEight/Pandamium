# Dynamic-root entry/exit codes for the Help hub and Snapshot News dialogs
# (mirror triggers/options/run_negative_input and triggers/mail). -2001/-2002:
# Help hub entry from the main menu list / Done back to it (help.dialog_origin).
# -3001/-3002/-3010/-3100/-3101/-3102/-3110: Snapshot News entries from the
# menu lists (snapshot_news.dialog_origin 1=options, 2=help/all_menus,
# 10=guide/options), Cancel (join/typed), and Done returns. Must precede the
# -999..-1 invalid-option line below.
execute if score @s help matches -2001 run scoreboard players set @s help.dialog_origin 1
execute if score @s help matches -2001 run return run function pandamium:triggers/help/dialog/show_hub
execute if score @s help matches -2002 run scoreboard players reset @s help.dialog_origin
execute if score @s help matches -2002 run return run dialog show @s pandamium:options
execute if score @s help matches -3001 run scoreboard players set @s snapshot_news.dialog_origin 1
execute if score @s help matches -3001 run return run function pandamium:triggers/help/dialog/show_snapshot_news
execute if score @s help matches -3002 run scoreboard players set @s snapshot_news.dialog_origin 2
execute if score @s help matches -3002 run return run function pandamium:triggers/help/dialog/show_snapshot_news
execute if score @s help matches -3010 run scoreboard players set @s snapshot_news.dialog_origin 10
execute if score @s help matches -3010 run return run function pandamium:triggers/help/dialog/show_snapshot_news
execute if score @s help matches -3100 run scoreboard players reset @s snapshot_news.dialog_origin
execute if score @s help matches -3100 run return run dialog clear @s
execute if score @s help matches -3101 run scoreboard players reset @s snapshot_news.dialog_origin
execute if score @s help matches -3101 run return run dialog show @s pandamium:options
execute if score @s help matches -3102 run scoreboard players reset @s snapshot_news.dialog_origin
execute if score @s help matches -3102 run return run dialog show @s pandamium:help/all_menus
execute if score @s help matches -3110 run scoreboard players reset @s snapshot_news.dialog_origin
execute if score @s help matches -3110 run return run dialog show @s pandamium:guide/options
execute if score @s help matches -999..-1 run return run tellraw @s [{text:"[Help]",color:"dark_red"},{text:" That is not a valid option!",color:"red"}]
execute if score @s help matches 1 run return run dialog show @s pandamium:trigger_help
execute if score @s help matches 2 run return run dialog show @s pandamium:help/getting_started
execute if score @s help matches 3 run return run dialog show @s pandamium:help/faq
execute if score @s help matches 4 run return run dialog show @s pandamium:help/rules
execute if score @s help matches 5 run return run dialog show @s pandamium:help/commands
execute if score @s help matches 6 run return run dialog show @s pandamium:help/ranks
execute if score @s help matches 7 run return run dialog show @s pandamium:help/vote_rewards
execute if score @s help matches 8 run return run dialog show @s pandamium:help/custom_features
execute if score @s help matches 9 run return run dialog show @s pandamium:help/contact
execute if score @s help matches 13 run return run dialog show @s pandamium:help/commands/how_commands_work
execute if score @s help matches 10 run return run dialog show @s pandamium:help/custom_features/advancements
execute if score @s help matches 11 run return run dialog show @s pandamium:help/custom_features/custom_recipes
execute if score @s help matches 12 run return run dialog show @s pandamium:help/custom_features/mob_heads
execute if score @s help matches 14 run return run dialog show @s pandamium:help/custom_features/mini_blocks
execute if score @s help matches 30 run return run function pandamium:triggers/help/list_all/mob_heads
execute if score @s help matches 31 run return run function pandamium:triggers/help/list_all/mini_blocks
execute if score @s help matches 32 run return run function pandamium:triggers/help/list_all/traded_mini_blocks
execute if score @s help matches 33 run return run dialog show @s pandamium:help/custom_features/parkour
execute if score @s help matches 34 run return run dialog show @s pandamium:help/custom_features/homes
execute if score @s help matches 28 run return run function pandamium:triggers/help/list_all/christmas_mini_blocks
execute if score @s help matches 15 run return run dialog show @s pandamium:help/custom_features/other
execute if score @s help matches 16 run return run dialog show @s pandamium:help/faq/the_end
execute if score @s help matches 17 run return run dialog show @s pandamium:help/faq/towns
execute if score @s help matches 18 run return run dialog show @s pandamium:help/faq/tnt
execute if score @s help matches 19 run return run dialog show @s pandamium:help/faq/mods
execute if score @s help matches 20 run return run dialog show @s pandamium:help/faq/lost_legacy_data
execute if score @s help matches 21 run return run dialog show @s pandamium:help/commands/general
execute if score @s help matches 22 run return run dialog show @s pandamium:help/commands/informational
execute if score @s help matches 23 run return run dialog show @s pandamium:help/commands/supporter
execute at @s if score @s help matches 24 run playsound minecraft:item.book.page_turn ui @s ~ ~ ~ 1 1.2
execute if score @s help matches 24 run return run dialog show @s pandamium:help_guidebook
execute if score @s help matches 25 run return run dialog show @s pandamium:help/supporter
execute if score @s help matches 26 run return run dialog show @s pandamium:help/warps
execute if score @s help matches 27 run return run dialog show @s pandamium:help/custom_features/seasonal_features
execute if score @s help matches 29 run return run dialog show @s pandamium:help/mail
execute if score @s help matches -1000 run scoreboard players reset @s help.dialog_origin
execute if score @s help matches -1000 run return run dialog clear @s

execute if score @s help matches 1000 run tag @s add introduction_screen
execute if score @s help matches 1000 run tag @s remove help_screen
execute if score @s help matches 1000 run tag @s remove options_screen
execute if score @s help matches 1000 run return run dialog show @s pandamium:guide/introduction
execute if score @s help matches 1001 run tag @s add help_screen
execute if score @s help matches 1001 run tag @s remove options_screen
execute if score @s help matches 1001 run tag @s remove introduction_screen
execute if score @s help matches 1001 run return run dialog show @s pandamium:guide/help
execute if score @s help matches 1002 run tag @s add options_screen
execute if score @s help matches 1002 run tag @s remove help_screen
execute if score @s help matches 1002 run tag @s remove introduction_screen
execute if score @s help matches 1002 run return run dialog show @s pandamium:guide/options
tellraw @s [{text:"[Help]",color:"dark_red"},{text:" That is not a valid option!",color:"red"}]
