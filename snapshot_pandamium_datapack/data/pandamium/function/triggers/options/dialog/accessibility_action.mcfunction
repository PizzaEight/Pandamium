#> Applies an Accessibility dialog action, then rebuilds the dialog so its state label is current.
execute if score @s options matches -100201 if score @s pronouns_type matches 3.. run scoreboard players set @s pronouns_type -1
execute if score @s options matches -100201 run scoreboard players add @s pronouns_type 1
execute if score @s options matches -100201 if score @s pronouns_type matches 0 run data remove storage pandamium.db.players:io selected.entry.data.pronouns_type
execute if score @s options matches -100201 if score @s pronouns_type matches 1..3 store result storage pandamium.db.players:io selected.entry.data.pronouns_type byte 1 run scoreboard players get @s pronouns_type
execute if score @s options matches -100201 run function pandamium:utils/database/players/save
execute if score @s options matches -100201 run function pandamium:player/update_tablist_value
execute if score @s options matches -100201 run scoreboard players reset @s[scores={pronouns_type=0}] pronouns_type
execute if score @s options matches -100202 run scoreboard players add @s secondary_pronouns_type 1
execute if score @s options matches -100202 if score @s secondary_pronouns_type matches 4.. run scoreboard players reset @s secondary_pronouns_type
execute if score @s options matches -100202 if score @s secondary_pronouns_type = @s pronouns_type run scoreboard players add @s secondary_pronouns_type 1
execute if score @s options matches -100202 if score @s secondary_pronouns_type matches 4.. run scoreboard players reset @s secondary_pronouns_type
execute if score @s options matches -100202 if score @s secondary_pronouns_type matches 0 run data remove storage pandamium.db.players:io selected.entry.data.secondary_pronouns_type
execute if score @s options matches -100202 if score @s secondary_pronouns_type matches 1..3 store result storage pandamium.db.players:io selected.entry.data.secondary_pronouns_type byte 1 run scoreboard players get @s secondary_pronouns_type
execute if score @s options matches -100202 run function pandamium:utils/database/players/save
execute if score @s options matches -100202 run function pandamium:player/update_tablist_value
execute if score @s options matches -100202 run scoreboard players reset @s[scores={secondary_pronouns_type=0}] secondary_pronouns_type
execute if score @s options matches -100203 store success score @s optn.disable_dynamic_triggers.tpa_names unless score @s optn.disable_dynamic_triggers.tpa_names matches 1
execute if score @s options matches -100204 store success score @s optn.disable_dynamic_triggers.home_names unless score @s optn.disable_dynamic_triggers.home_names matches 1
execute if score @s options matches -100205 store success score @s optn.enable_dynamic_triggers.mail_names unless score @s optn.enable_dynamic_triggers.mail_names matches 1
execute if score @s options matches -100205 run scoreboard players reset @s[scores={optn.enable_dynamic_triggers.mail_names=0}] optn.enable_dynamic_triggers.mail_names
execute if score @s options matches -100206 store success score @s optn.disable_dynamic_triggers.warp_names unless score @s optn.disable_dynamic_triggers.warp_names matches 1
function pandamium:triggers/options/dialog/accessibility
