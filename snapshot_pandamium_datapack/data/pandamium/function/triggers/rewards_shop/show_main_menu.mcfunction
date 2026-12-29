data modify storage pandamium:rewards_shop dialogs.main_menu.dialog.body[0].contents set value {text:\
  "Use the Rewards Shop to get items and mobs using vote credits from voting for this server! You will common treasure, unique custom items, and snapshot content to play with as soon as it comes out!\n\n",extra:[\
  {color:"yellow",text:"You have no reward credits"},\
  {color:"aqua",text:"\nᴄʟɪᴄᴋ ʜᴇʀᴇ ᴛᴏ ᴇᴀʀɴ ᴍᴏʀᴇ ᴄʀᴇᴅɪᴛs!",underlined:true,hover_event:{action:"show_text",value:{color:"aqua",text:"Click to view the voting links"}},click_event:{action:"run_command",command:"trigger vote"}},\
  {color:"gray",italic:true,text:"\n\nHover over the item for more information"}\
]}
execute if score @s reward_credits matches 1 run data modify storage pandamium:rewards_shop dialogs.main_menu.dialog.body[0].contents.extra[0] set value [{color:"yellow",text:"You have "},{bold:true,color:"gold",text:"1"}," reward credit"]
execute if score @s reward_credits matches 2.. run function pandamium:utils/resolve_text_component {write_to:"storage pandamium:rewards_shop dialogs.main_menu.dialog.body[0].contents.extra[0]",text_component:[{color:"yellow",text:"You have "},{bold:true,color:"gold",score:{name:"@s",objective:"reward_credits"}}," reward credits"]}
# Dynamic exit (mirrors triggers/options/dialog/main_menu): reset the shared
# template exit to the Close default, then Done returns to the menu recorded in
# rewards_shop.dialog_origin (1..10, set by the 1000101..1000110 entry codes in
# logic). Keep the route until this root is exited; sub-pages below preserve it.
data modify storage pandamium:rewards_shop dialogs.main_menu.dialog.exit_action set value {label:"Close",action:{type:"minecraft:run_command",command:"trigger rewards_shop set 1000001"}}
execute if score @s rewards_shop.dialog_origin matches 1 run data modify storage pandamium:rewards_shop dialogs.main_menu.dialog.exit_action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger rewards_shop set 1000011"}}
execute if score @s rewards_shop.dialog_origin matches 2 run data modify storage pandamium:rewards_shop dialogs.main_menu.dialog.exit_action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger rewards_shop set 1000012"}}
execute if score @s rewards_shop.dialog_origin matches 3 run data modify storage pandamium:rewards_shop dialogs.main_menu.dialog.exit_action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger rewards_shop set 1000013"}}
execute if score @s rewards_shop.dialog_origin matches 4 run data modify storage pandamium:rewards_shop dialogs.main_menu.dialog.exit_action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger rewards_shop set 1000014"}}
execute if score @s rewards_shop.dialog_origin matches 5 run data modify storage pandamium:rewards_shop dialogs.main_menu.dialog.exit_action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger rewards_shop set 1000015"}}
execute if score @s rewards_shop.dialog_origin matches 6 run data modify storage pandamium:rewards_shop dialogs.main_menu.dialog.exit_action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger rewards_shop set 1000016"}}
execute if score @s rewards_shop.dialog_origin matches 7 run data modify storage pandamium:rewards_shop dialogs.main_menu.dialog.exit_action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger rewards_shop set 1000017"}}
execute if score @s rewards_shop.dialog_origin matches 8 run data modify storage pandamium:rewards_shop dialogs.main_menu.dialog.exit_action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger rewards_shop set 1000018"}}
execute if score @s rewards_shop.dialog_origin matches 9 run data modify storage pandamium:rewards_shop dialogs.main_menu.dialog.exit_action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger rewards_shop set 1000019"}}
execute if score @s rewards_shop.dialog_origin matches 10 run data modify storage pandamium:rewards_shop dialogs.main_menu.dialog.exit_action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger rewards_shop set 1000020"}}
function pandamium:utils/show_dialog with storage pandamium:rewards_shop dialogs.main_menu
