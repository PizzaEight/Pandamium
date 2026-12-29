execute unless score <month> global matches 12 run return run function pandamium:triggers/options/dialog/main_menu
scoreboard players set <option_value> variable -1
scoreboard players operation <option_value> variable = @s optn.disable_christmas_mobs
execute unless score <option_value> variable matches 0..2 run scoreboard players set <option_value> variable 0
execute if score <option_value> variable matches 0 run scoreboard players set @s optn.disable_christmas_mobs 2
execute if score <option_value> variable matches 2 run scoreboard players set @s optn.disable_christmas_mobs 1
execute if score <option_value> variable matches 1 run scoreboard players reset @s optn.disable_christmas_mobs
function pandamium:triggers/options/dialog/christmas
