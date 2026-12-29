#> Applies a Gameplay dialog action, then rebuilds the dialog so its state label is current.
execute if score @s options matches -100101 store success score @s disable_keep_inventory unless score @s disable_keep_inventory matches 1
execute if score @s options matches -100101 run scoreboard players reset @s[scores={disable_keep_inventory=0}] disable_keep_inventory
execute if score @s options matches -100102 run scoreboard players set <option_value> variable -1
execute if score @s options matches -100102 run scoreboard players operation <option_value> variable = @s optn.disable_phantom_spawning
execute if score @s options matches -100102 unless score <option_value> variable matches 0..2 run scoreboard players set <option_value> variable 0
execute if score @s options matches -100102 if score <option_value> variable matches 0 run scoreboard players set @s optn.disable_phantom_spawning 2
execute if score @s options matches -100102 if score <option_value> variable matches 2 run scoreboard players set @s optn.disable_phantom_spawning 1
execute if score @s options matches -100102 if score <option_value> variable matches 1 run scoreboard players reset @s optn.disable_phantom_spawning
execute if score @s options matches -100103 store success score @s disable_attack_indicator unless score @s disable_attack_indicator matches 1
execute if score @s options matches -100103 run scoreboard players reset @s[scores={disable_attack_indicator=0}] disable_attack_indicator
execute if score @s options matches -100104 store success score @s sneak_to_sit unless score @s sneak_to_sit matches 1
execute if score @s options matches -100104 run scoreboard players reset @s[scores={sneak_to_sit=0}] sneak_to_sit
execute if score @s options matches -100105 store success score @s optn.disable_locator_bar unless score @s optn.disable_locator_bar matches 1
execute if score @s options matches -100105 run scoreboard players reset @s[scores={optn.disable_locator_bar=0}] optn.disable_locator_bar
execute if score @s options matches -100105 run function pandamium:player/update_locator_bar
execute if score @s options matches -100106 unless predicate pandamium:player/min_gameplay_perms/elder run return run function pandamium:triggers/options/dialog/gameplay
execute if score @s options matches -100106 store success score @s hide_auto_messages unless score @s hide_auto_messages matches 1
execute if score @s options matches -100106 run scoreboard players reset @s[scores={hide_auto_messages=0}] hide_auto_messages
function pandamium:triggers/options/dialog/gameplay
