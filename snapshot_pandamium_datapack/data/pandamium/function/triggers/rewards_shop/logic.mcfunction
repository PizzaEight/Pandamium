# close menu
execute if score @s rewards_shop matches 1000001 run scoreboard players reset @s rewards_shop.dialog_origin
execute if score @s rewards_shop matches 1000001 run return run dialog clear @s
# Dynamic-root entry/exit codes (mirror triggers/options/run_negative_input and
# triggers/mail): 1000101..1000110 record the invoking menu in
# rewards_shop.dialog_origin (1=options, 2=help/all_menus, 3=quick_actions,
# 4..9=quick_actions/aggressive|brown|lazy|playful|weak|worried, 10=guide/
# options) and open the main menu; 1000001 above is Close (typed
# /trigger rewards_shop), 1000011..1000020 are Done returns to that menu.
# Positive ranges only: every negative score is a buy (see below).
execute if score @s rewards_shop matches 1000101 run scoreboard players set @s rewards_shop.dialog_origin 1
execute if score @s rewards_shop matches 1000101 run return run function pandamium:triggers/rewards_shop/show_main_menu
execute if score @s rewards_shop matches 1000102 run scoreboard players set @s rewards_shop.dialog_origin 2
execute if score @s rewards_shop matches 1000102 run return run function pandamium:triggers/rewards_shop/show_main_menu
execute if score @s rewards_shop matches 1000103 run scoreboard players set @s rewards_shop.dialog_origin 3
execute if score @s rewards_shop matches 1000103 run return run function pandamium:triggers/rewards_shop/show_main_menu
execute if score @s rewards_shop matches 1000104 run scoreboard players set @s rewards_shop.dialog_origin 4
execute if score @s rewards_shop matches 1000104 run return run function pandamium:triggers/rewards_shop/show_main_menu
execute if score @s rewards_shop matches 1000105 run scoreboard players set @s rewards_shop.dialog_origin 5
execute if score @s rewards_shop matches 1000105 run return run function pandamium:triggers/rewards_shop/show_main_menu
execute if score @s rewards_shop matches 1000106 run scoreboard players set @s rewards_shop.dialog_origin 6
execute if score @s rewards_shop matches 1000106 run return run function pandamium:triggers/rewards_shop/show_main_menu
execute if score @s rewards_shop matches 1000107 run scoreboard players set @s rewards_shop.dialog_origin 7
execute if score @s rewards_shop matches 1000107 run return run function pandamium:triggers/rewards_shop/show_main_menu
execute if score @s rewards_shop matches 1000108 run scoreboard players set @s rewards_shop.dialog_origin 8
execute if score @s rewards_shop matches 1000108 run return run function pandamium:triggers/rewards_shop/show_main_menu
execute if score @s rewards_shop matches 1000109 run scoreboard players set @s rewards_shop.dialog_origin 9
execute if score @s rewards_shop matches 1000109 run return run function pandamium:triggers/rewards_shop/show_main_menu
execute if score @s rewards_shop matches 1000110 run scoreboard players set @s rewards_shop.dialog_origin 10
execute if score @s rewards_shop matches 1000110 run return run function pandamium:triggers/rewards_shop/show_main_menu
execute if score @s rewards_shop matches 1000011 run scoreboard players reset @s rewards_shop.dialog_origin
execute if score @s rewards_shop matches 1000011 run return run dialog show @s pandamium:options
execute if score @s rewards_shop matches 1000012 run scoreboard players reset @s rewards_shop.dialog_origin
execute if score @s rewards_shop matches 1000012 run return run dialog show @s pandamium:help/all_menus
execute if score @s rewards_shop matches 1000013 run scoreboard players reset @s rewards_shop.dialog_origin
execute if score @s rewards_shop matches 1000013 run return run dialog show @s pandamium:quick_actions
execute if score @s rewards_shop matches 1000014 run scoreboard players reset @s rewards_shop.dialog_origin
execute if score @s rewards_shop matches 1000014 run return run dialog show @s pandamium:quick_actions/aggressive
execute if score @s rewards_shop matches 1000015 run scoreboard players reset @s rewards_shop.dialog_origin
execute if score @s rewards_shop matches 1000015 run return run dialog show @s pandamium:quick_actions/brown
execute if score @s rewards_shop matches 1000016 run scoreboard players reset @s rewards_shop.dialog_origin
execute if score @s rewards_shop matches 1000016 run return run dialog show @s pandamium:quick_actions/lazy
execute if score @s rewards_shop matches 1000017 run scoreboard players reset @s rewards_shop.dialog_origin
execute if score @s rewards_shop matches 1000017 run return run dialog show @s pandamium:quick_actions/playful
execute if score @s rewards_shop matches 1000018 run scoreboard players reset @s rewards_shop.dialog_origin
execute if score @s rewards_shop matches 1000018 run return run dialog show @s pandamium:quick_actions/weak
execute if score @s rewards_shop matches 1000019 run scoreboard players reset @s rewards_shop.dialog_origin
execute if score @s rewards_shop matches 1000019 run return run dialog show @s pandamium:quick_actions/worried
execute if score @s rewards_shop matches 1000020 run scoreboard players reset @s rewards_shop.dialog_origin
execute if score @s rewards_shop matches 1000020 run return run dialog show @s pandamium:guide/options
# sub-page Done return: back to the shop main menu, preserving the origin
execute if score @s rewards_shop matches 1000031 run return run function pandamium:triggers/rewards_shop/show_main_menu
# main menu (typed: clear any stale origin, mirroring triggers/options/main;
# the 101/102/201 sub-pages below preserve it)
execute if score @s rewards_shop matches 1..99 run scoreboard players set @s rewards_shop.dialog_origin 0
execute if score @s rewards_shop matches 1..99 run scoreboard players reset @s rewards_shop.page
execute if score @s rewards_shop matches 1..99 run return run function pandamium:triggers/rewards_shop/show_main_menu
# submenus
execute if score @s rewards_shop matches 201 run scoreboard players set @s rewards_shop.page 3
execute if score @s rewards_shop matches 201 run data modify storage pandamium:rewards_shop dialogs.all.dialog.body[{__own_player_head__:true}].item.components.minecraft:profile.name set from storage pandamium:temp username
execute if score @s rewards_shop matches 201 run return run function pandamium:utils/show_dialog with storage pandamium:rewards_shop dialogs.all
execute if score @s rewards_shop matches 101 run scoreboard players set @s rewards_shop.page 1
execute if score @s rewards_shop matches 101 run data modify storage pandamium:rewards_shop dialogs.misc.dialog.body[{__own_player_head__:true}].item.components.minecraft:profile.name set from storage pandamium:temp username
execute if score @s rewards_shop matches 101 run return run function pandamium:utils/show_dialog with storage pandamium:rewards_shop dialogs.misc
execute if score @s rewards_shop matches 102 run scoreboard players set @s rewards_shop.page 2
execute if score @s rewards_shop matches 102 run return run function pandamium:utils/show_dialog with storage pandamium:rewards_shop dialogs.winter_drop_2026
# rewards
scoreboard players set <success> variable 0
execute if score @s rewards_shop matches ..-1 store success score <success> variable run function pandamium:triggers/rewards_shop/buy/main
execute at @s if score <success> variable matches 1 run playsound minecraft:ui.button.click ui @s ~ ~ ~ 0.25
execute at @s if score <success> variable matches 1 run playsound minecraft:block.note_block.pling ui @s ~ ~ ~ 0.25 1.9
execute at @s if score <success> variable matches 0 run playsound minecraft:block.note_block.didgeridoo ui @s ~ ~ ~ 0.25 0
execute if score @s rewards_shop matches ..-1 if score <success> variable matches 1 run scoreboard players operation @s reward_credits -= <cost> variable
execute if score @s rewards_shop matches ..-1 if score <success> variable matches 1 run function pandamium:triggers/rewards_shop/buy/prepare_success_dialog
