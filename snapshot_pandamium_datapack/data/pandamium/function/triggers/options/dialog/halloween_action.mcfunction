execute unless score <month> global matches 10 run return run function pandamium:triggers/options/dialog/main_menu
execute store success score @s optn.disable_flying_eyeballs unless score @s optn.disable_flying_eyeballs matches 1
scoreboard players reset @s[scores={optn.disable_flying_eyeballs=0}] optn.disable_flying_eyeballs
function pandamium:triggers/options/dialog/halloween
