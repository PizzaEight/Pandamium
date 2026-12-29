# Consumes main.missing[0] entries one by one, building main.array sprite
# contents (player-object faces with name hovers, <array_per_row> per row).
# Caller sets <array_per_row> and <array_i> (0) and seeds main.array with [""].
data modify storage pandamium:local functions."pandamium:triggers/help.advancements/main".entry set from storage pandamium:local functions."pandamium:triggers/help.advancements/main".missing[0]
data modify storage pandamium:local functions."pandamium:triggers/help.advancements/main".entry.profile set from storage pandamium:local functions."pandamium:triggers/help.advancements/main".entry.item.components."minecraft:profile".properties
execute if score <array_i> variable matches 1.. run scoreboard players operation <array_mod> variable = <array_i> variable
execute if score <array_i> variable matches 1.. run scoreboard players operation <array_mod> variable %= <array_per_row> variable
execute if score <array_i> variable matches 1.. if score <array_mod> variable matches 0 run data modify storage pandamium:local functions."pandamium:triggers/help.advancements/main".array append value "\n\n"
execute if score <array_i> variable matches 1.. unless score <array_mod> variable matches 0 run data modify storage pandamium:local functions."pandamium:triggers/help.advancements/main".array append value "     "
function pandamium:triggers/help.advancements/break_down_progress/array_step
scoreboard players add <array_i> variable 1
data remove storage pandamium:local functions."pandamium:triggers/help.advancements/main".missing[0]
execute if data storage pandamium:local functions."pandamium:triggers/help.advancements/main".missing[0] run function pandamium:triggers/help.advancements/break_down_progress/array_loop
