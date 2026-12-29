# arguments: message
$data modify storage pandamium:temp rewards_shop_fail_dialog set value {dialog:{type:"minecraft:notice",title:"Rewards Shop",body:{type:"minecraft:plain_message",width:400,contents:$(message)},can_close_with_escape:1b,action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger rewards_shop set 1000031"}}}}
execute if score @s rewards_shop.page matches 1 run data modify storage pandamium:temp rewards_shop_fail_dialog.dialog.action.action.command set value "trigger rewards_shop set 101"
execute if score @s rewards_shop.page matches 2 run data modify storage pandamium:temp rewards_shop_fail_dialog.dialog.action.action.command set value "trigger rewards_shop set 102"
execute if score @s rewards_shop.page matches 3 run data modify storage pandamium:temp rewards_shop_fail_dialog.dialog.action.action.command set value "trigger rewards_shop set 201"
function pandamium:utils/show_dialog with storage pandamium:temp rewards_shop_fail_dialog
return fail
