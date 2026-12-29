# Dynamic-root entry/exit codes (mirror triggers/options/run_negative_input and
# triggers/mail): -61..-70 record the invoking menu in
# help.advancements.dialog_origin (1=options, 2=help/all_menus, 3=quick_actions,
# 4..9=quick_actions/aggressive|brown|lazy|playful|weak|worried, 10=guide/options)
# and open the dialog; -71 is Close (typed /trigger help.advancements), -72..-81
# are Done returns to that menu; -82 is the progress/complete-screen return
# (preserve the origin, back to the main menu above). Must precede the ..-1
# invalid-option line below.
execute if score @s help.advancements matches -61 run scoreboard players set @s help.advancements.dialog_origin 1
execute if score @s help.advancements matches -61 run return run function pandamium:triggers/help.advancements/dialog/main_menu
execute if score @s help.advancements matches -62 run scoreboard players set @s help.advancements.dialog_origin 2
execute if score @s help.advancements matches -62 run return run function pandamium:triggers/help.advancements/dialog/main_menu
execute if score @s help.advancements matches -63 run scoreboard players set @s help.advancements.dialog_origin 3
execute if score @s help.advancements matches -63 run return run function pandamium:triggers/help.advancements/dialog/main_menu
execute if score @s help.advancements matches -64 run scoreboard players set @s help.advancements.dialog_origin 4
execute if score @s help.advancements matches -64 run return run function pandamium:triggers/help.advancements/dialog/main_menu
execute if score @s help.advancements matches -65 run scoreboard players set @s help.advancements.dialog_origin 5
execute if score @s help.advancements matches -65 run return run function pandamium:triggers/help.advancements/dialog/main_menu
execute if score @s help.advancements matches -66 run scoreboard players set @s help.advancements.dialog_origin 6
execute if score @s help.advancements matches -66 run return run function pandamium:triggers/help.advancements/dialog/main_menu
execute if score @s help.advancements matches -67 run scoreboard players set @s help.advancements.dialog_origin 7
execute if score @s help.advancements matches -67 run return run function pandamium:triggers/help.advancements/dialog/main_menu
execute if score @s help.advancements matches -68 run scoreboard players set @s help.advancements.dialog_origin 8
execute if score @s help.advancements matches -68 run return run function pandamium:triggers/help.advancements/dialog/main_menu
execute if score @s help.advancements matches -69 run scoreboard players set @s help.advancements.dialog_origin 9
execute if score @s help.advancements matches -69 run return run function pandamium:triggers/help.advancements/dialog/main_menu
execute if score @s help.advancements matches -70 run scoreboard players set @s help.advancements.dialog_origin 10
execute if score @s help.advancements matches -70 run return run function pandamium:triggers/help.advancements/dialog/main_menu
execute if score @s help.advancements matches -71 run scoreboard players reset @s help.advancements.dialog_origin
execute if score @s help.advancements matches -71 run return run dialog clear @s
execute if score @s help.advancements matches -72 run scoreboard players reset @s help.advancements.dialog_origin
execute if score @s help.advancements matches -72 run return run dialog show @s pandamium:options
execute if score @s help.advancements matches -73 run scoreboard players reset @s help.advancements.dialog_origin
execute if score @s help.advancements matches -73 run return run dialog show @s pandamium:help/all_menus
execute if score @s help.advancements matches -74 run scoreboard players reset @s help.advancements.dialog_origin
execute if score @s help.advancements matches -74 run return run dialog show @s pandamium:quick_actions
execute if score @s help.advancements matches -75 run scoreboard players reset @s help.advancements.dialog_origin
execute if score @s help.advancements matches -75 run return run dialog show @s pandamium:quick_actions/aggressive
execute if score @s help.advancements matches -76 run scoreboard players reset @s help.advancements.dialog_origin
execute if score @s help.advancements matches -76 run return run dialog show @s pandamium:quick_actions/brown
execute if score @s help.advancements matches -77 run scoreboard players reset @s help.advancements.dialog_origin
execute if score @s help.advancements matches -77 run return run dialog show @s pandamium:quick_actions/lazy
execute if score @s help.advancements matches -78 run scoreboard players reset @s help.advancements.dialog_origin
execute if score @s help.advancements matches -78 run return run dialog show @s pandamium:quick_actions/playful
execute if score @s help.advancements matches -79 run scoreboard players reset @s help.advancements.dialog_origin
execute if score @s help.advancements matches -79 run return run dialog show @s pandamium:quick_actions/weak
execute if score @s help.advancements matches -80 run scoreboard players reset @s help.advancements.dialog_origin
execute if score @s help.advancements matches -80 run return run dialog show @s pandamium:quick_actions/worried
execute if score @s help.advancements matches -81 run scoreboard players reset @s help.advancements.dialog_origin
execute if score @s help.advancements matches -81 run return run dialog show @s pandamium:guide/options
execute if score @s help.advancements matches -82 run return run function pandamium:triggers/help.advancements/dialog/main_menu
execute if score @s help.advancements matches ..-1 run return run tellraw @s [{text:"[Help]",color:"dark_red"},{text:" That is not a valid option!",color:"red"}]
# A fresh typed 1..99 has no menu to return to, so clear any stale origin
# (mirrors triggers/options/main). The chat print_menu (2) does not reset.
execute if score @s help.advancements matches 1..99 unless score @s help.advancements matches 2 run scoreboard players set @s help.advancements.dialog_origin 0
execute if score @s help.advancements matches 1..99 unless score @s help.advancements matches 2 run return run function pandamium:triggers/help.advancements/dialog/main_menu
execute if score @s help.advancements matches 2 run return run function pandamium:triggers/help.advancements/print_menu
execute unless score @s help.advancements matches 101..199 unless score @s help.advancements matches 201..299 run return run tellraw @s [{text:"[Help]",color:"dark_red"},{text:" That is not a valid option!",color:"red"}]
scoreboard players operation <type> variable = @s help.advancements
scoreboard players operation <type> variable %= #100 constant
execute unless score <type> variable matches 1..15 run return run tellraw @s [{text:"[Help]",color:"dark_red"},{text:" That is not a valid option!",color:"red"}]
execute if score <type> variable matches 1 if predicate {type:"minecraft:entity_properties",entity:"this",predicate:{"minecraft:type_specific/player":{advancements:{"pandamium:pandamium/mini_blocks/craft_every_mini_block":true}}}} run return run dialog show @s {type:"minecraft:notice",title:"Advancement Complete!","body":[{"type":"minecraft:plain_message","contents":["",{"color":"dark_green","bold":true,"text":"You've collected every mini block! congrats?"}],"width": 500}],can_close_with_escape:1b,action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger help.advancements set -82"}}}
execute if score <type> variable matches 1 run function pandamium:triggers/help.advancements/get_advancement_progress/craft_every_mini_block
execute if score <type> variable matches 11 if predicate {type:"minecraft:entity_properties",entity:"this",predicate:{"minecraft:type_specific/player":{advancements:{"pandamium:pandamium/mini_blocks/obtain_unobtainable_mini_blocks":true}}}} run return run dialog show @s {type:"minecraft:notice",title:"Advancement Complete!","body":[{"type":"minecraft:plain_message","contents":["",{"color":"dark_green","bold":true,"text":"You've obtained every unobtainable mini block! what?"}],"width": 500}],can_close_with_escape:1b,action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger help.advancements set -82"}}}
execute if score <type> variable matches 11 run function pandamium:triggers/help.advancements/get_advancement_progress/obtain_unobtainable_mini_blocks
execute if score <type> variable matches 2 if predicate {type:"minecraft:entity_properties",entity:"this",predicate:{"minecraft:type_specific/player":{advancements:{"pandamium:pandamium/mob_heads/obtain_every_mob_head":true}}}} run return run dialog show @s {type:"minecraft:notice",title:"Advancement Complete!","body":[{"type":"minecraft:plain_message","contents":["",{"color":"dark_green","bold":true,"text":"You've collected every mob head! congrats?"}],"width": 500}],can_close_with_escape:1b,action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger help.advancements set -82"}}}
execute if score <type> variable matches 2 run function pandamium:triggers/help.advancements/get_advancement_progress/obtain_every_mob_head
execute if score <type> variable matches 12 if predicate {type:"minecraft:entity_properties",entity:"this",predicate:{"minecraft:type_specific/player":{advancements:{"pandamium:pandamium/mob_heads/obtain_every_panda_head":true}}}} run return run dialog show @s {type:"minecraft:notice",title:"Advancement Complete!","body":[{"type":"minecraft:plain_message","contents":["",{"color":"dark_green","bold":true,"text":"You've collected every Panda head!"}],"width": 500}],can_close_with_escape:1b,action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger help.advancements set -82"}}}
execute if score <type> variable matches 12 run function pandamium:triggers/help.advancements/get_advancement_progress/obtain_every_panda_head
execute if score <type> variable matches 13 if predicate {type:"minecraft:entity_properties",entity:"this",predicate:{"minecraft:type_specific/player":{advancements:{"pandamium:pandamium/mob_heads/obtain_every_wolf_head":true}}}} run return run dialog show @s {type:"minecraft:notice",title:"Advancement Complete!","body":[{"type":"minecraft:plain_message","contents":["",{"color":"dark_green","bold":true,"text":"You've collected every Wolf head!"}],"width": 500}],can_close_with_escape:1b,action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger help.advancements set -82"}}}
execute if score <type> variable matches 13 run function pandamium:triggers/help.advancements/get_advancement_progress/obtain_every_wolf_head
execute if score <type> variable matches 14 if predicate {type:"minecraft:entity_properties",entity:"this",predicate:{"minecraft:type_specific/player":{advancements:{"pandamium:pandamium/mob_heads/obtain_every_cat_head":true}}}} run return run dialog show @s {type:"minecraft:notice",title:"Advancement Complete!","body":[{"type":"minecraft:plain_message","contents":["",{"color":"dark_green","bold":true,"text":"You've collected every Cat head!"}],"width": 500}],can_close_with_escape:1b,action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger help.advancements set -82"}}}
execute if score <type> variable matches 14 run function pandamium:triggers/help.advancements/get_advancement_progress/obtain_every_cat_head
execute if score <type> variable matches 3 if predicate {type:"minecraft:entity_properties",entity:"this",predicate:{"minecraft:type_specific/player":{advancements:{"minecraft:adventure/adventuring_time":true}}}} run return run dialog show @s {type:"minecraft:notice",title:"Advancement Complete!","body":[{"type":"minecraft:plain_message","contents":["",{"color":"dark_green","bold":true,"text":"You've visited every biome!"}],"width": 500}],can_close_with_escape:1b,action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger help.advancements set -82"}}}
execute if score <type> variable matches 3 run function pandamium:triggers/help.advancements/get_advancement_progress/adventuring_time
execute if score <type> variable matches 4 if predicate {type:"minecraft:entity_properties",entity:"this",predicate:{"minecraft:type_specific/player":{advancements:{"minecraft:adventure/kill_all_mobs":true}}}} run return run dialog show @s {type:"minecraft:notice",title:"Advancement Complete!","body":[{"type":"minecraft:plain_message","contents":["",{"color":"dark_green","bold":true,"text":"You've killed every monster type!"}],"width": 500}],can_close_with_escape:1b,action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger help.advancements set -82"}}}
execute if score <type> variable matches 4 run function pandamium:triggers/help.advancements/get_advancement_progress/kill_all_mobs
execute if score <type> variable matches 5 if predicate {type:"minecraft:entity_properties",entity:"this",predicate:{"minecraft:type_specific/player":{advancements:{"minecraft:husbandry/balanced_diet":true}}}} run return run dialog show @s {type:"minecraft:notice",title:"Advancement Complete!","body":[{"type":"minecraft:plain_message","contents":["",{"color":"dark_green","bold":true,"text":"You've eaten every food type!"}],"width": 500}],can_close_with_escape:1b,action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger help.advancements set -82"}}}
execute if score <type> variable matches 5 run function pandamium:triggers/help.advancements/get_advancement_progress/balanced_diet
execute if score <type> variable matches 7 if predicate {type:"minecraft:entity_properties",entity:"this",predicate:{"minecraft:type_specific/player":{advancements:{"minecraft:husbandry/bred_all_animals":true}}}} run return run dialog show @s {type:"minecraft:notice",title:"Advancement Complete!","body":[{"type":"minecraft:plain_message","contents":["",{"color":"dark_green","bold":true,"text":"You've bred every animal type!"}],"width": 500}],can_close_with_escape:1b,action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger help.advancements set -82"}}}
execute if score <type> variable matches 7 run function pandamium:triggers/help.advancements/get_advancement_progress/bred_all_animals
execute if score <type> variable matches 6 if predicate {type:"minecraft:entity_properties",entity:"this",predicate:{"minecraft:type_specific/player":{advancements:{"minecraft:adventure/trim_with_all_exclusive_armor_patterns":true}}}} run return run dialog show @s {type:"minecraft:notice",title:"Advancement Complete!","body":[{"type":"minecraft:plain_message","contents":["",{"color":"dark_green","bold":true,"text":"You've applied every needed Armor Trim type!"}],"width": 500}],can_close_with_escape:1b,action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger help.advancements set -82"}}}
execute if score <type> variable matches 6 run function pandamium:triggers/help.advancements/get_advancement_progress/trim_with_all_exclusive_armor_patterns
execute if score <type> variable matches 8 if predicate {type:"minecraft:entity_properties",entity:"this",predicate:{"minecraft:type_specific/player":{advancements:{"minecraft:husbandry/complete_catalogue":true}}}} run return run dialog show @s {type:"minecraft:notice",title:"Advancement Complete!","body":[{"type":"minecraft:plain_message","contents":["",{"color":"dark_green","bold":true,"text":"You've tamed every cat type!"}],"width": 500}],can_close_with_escape:1b,action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger help.advancements set -82"}}}
execute if score <type> variable matches 8 run function pandamium:triggers/help.advancements/get_advancement_progress/complete_catalogue
execute if score <type> variable matches 9 if predicate {type:"minecraft:entity_properties",entity:"this",predicate:{"minecraft:type_specific/player":{advancements:{"minecraft:husbandry/whole_pack":true}}}} run return run dialog show @s {type:"minecraft:notice",title:"Advancement Complete!","body":[{"type":"minecraft:plain_message","contents":["",{"color":"dark_green","bold":true,"text":"You've tamed every wolf type!"}],"width": 500}],can_close_with_escape:1b,action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger help.advancements set -82"}}}
execute if score <type> variable matches 9 run function pandamium:triggers/help.advancements/get_advancement_progress/whole_pack
execute if score <type> variable matches 10 if predicate {type:"minecraft:entity_properties",entity:"this",predicate:{"minecraft:type_specific/player":{advancements:{"minecraft:nether/explore_nether":true}}}} run return run dialog show @s {type:"minecraft:notice",title:"Advancement Complete!","body":[{"type":"minecraft:plain_message","contents":["",{"color":"dark_green","bold":true,"text":"You've explored every Nether biome!"}],"width": 500}],can_close_with_escape:1b,action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger help.advancements set -82"}}}
execute if score <type> variable matches 10 run function pandamium:triggers/help.advancements/get_advancement_progress/explore_nether
execute if score <type> variable matches 15 if predicate {type:"minecraft:entity_properties",entity:"this",predicate:{"minecraft:type_specific/player":{advancements:{"pandamium:minecraft/adventure/obtain_all_discs":true}}}} run return run dialog show @s {type:"minecraft:notice",title:"Advancement Complete!","body":[{"type":"minecraft:plain_message","contents":["",{"color":"dark_green","bold":true,"text":"You've obtained every music disc!"}],"width": 500}],can_close_with_escape:1b,action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger help.advancements set -82"}}}
execute if score <type> variable matches 15 run function pandamium:triggers/help.advancements/get_advancement_progress/obtain_all_discs
execute if score @s help.advancements matches 101 run function pandamium:triggers/help.advancements/break_down_progress/craft_every_mini_block
execute if score @s help.advancements matches 111 run function pandamium:triggers/help.advancements/break_down_progress/obtain_unobtainable_mini_blocks
execute if score @s help.advancements matches 102 run function pandamium:triggers/help.advancements/break_down_progress/obtain_every_mob_head
execute if score @s help.advancements matches 201 run function pandamium:triggers/help.advancements/break_down_progress/craft_every_mini_block_array
execute if score @s help.advancements matches 202 run function pandamium:triggers/help.advancements/break_down_progress/obtain_every_mob_head_array
execute if score @s help.advancements matches 112 run function pandamium:triggers/help.advancements/break_down_progress/obtain_every_panda_head
execute if score @s help.advancements matches 113 run function pandamium:triggers/help.advancements/break_down_progress/obtain_every_wolf_head
execute if score @s help.advancements matches 114 run function pandamium:triggers/help.advancements/break_down_progress/obtain_every_cat_head
execute if score @s help.advancements matches 103 run function pandamium:triggers/help.advancements/break_down_progress/adventuring_time
execute if score @s help.advancements matches 104 run function pandamium:triggers/help.advancements/break_down_progress/kill_all_mobs
execute if score @s help.advancements matches 105 run function pandamium:triggers/help.advancements/break_down_progress/balanced_diet
execute if score @s help.advancements matches 107 run function pandamium:triggers/help.advancements/break_down_progress/bred_all_animals
execute if score @s help.advancements matches 106 run function pandamium:triggers/help.advancements/break_down_progress/trim_with_all_exclusive_armor_patterns
execute if score @s help.advancements matches 108 run function pandamium:triggers/help.advancements/break_down_progress/complete_catalogue
execute if score @s help.advancements matches 109 run function pandamium:triggers/help.advancements/break_down_progress/whole_pack
execute if score @s help.advancements matches 110 run function pandamium:triggers/help.advancements/break_down_progress/explore_nether
execute if score @s help.advancements matches 115 run function pandamium:triggers/help.advancements/break_down_progress/obtain_all_discs
data remove storage pandamium:local functions."pandamium:triggers/help.advancements/main"
