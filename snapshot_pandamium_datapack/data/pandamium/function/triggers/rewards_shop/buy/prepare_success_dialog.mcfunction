execute store result storage pandamium:temp rewards_shop_success.cost int 1 run scoreboard players get <cost> variable
execute store result storage pandamium:temp rewards_shop_success.credits int 1 run scoreboard players get @s reward_credits
data modify storage pandamium:temp rewards_shop_success.item set from storage pandamium:local functions."pandamium:trggiers/rewards_shop/buy/*".name
data modify storage pandamium:temp rewards_shop_success.return set value 1000031
execute if score @s rewards_shop.page matches 1 run data modify storage pandamium:temp rewards_shop_success.return set value 101
execute if score @s rewards_shop.page matches 2 run data modify storage pandamium:temp rewards_shop_success.return set value 102
execute if score @s rewards_shop.page matches 3 run data modify storage pandamium:temp rewards_shop_success.return set value 201
function pandamium:triggers/rewards_shop/buy/show_success_dialog with storage pandamium:temp rewards_shop_success
