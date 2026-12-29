#> Applies a style toggle to the LAST segment, then returns to the open editor.
# -10=bold, -11=italic, -12=underline, -13=strikethrough.
# ensure the player's entry is in io (a previous action's save may have cleared it)
execute unless data storage pandamium.db.players:io selected.entry run function pandamium:utils/database/players/load/self
execute store result storage pandamium:temp namehome_warn.home int 1 run scoreboard players get @s namehome.target
scoreboard players set <namehome.warned> variable 0
function pandamium:triggers/namehome/edit/warn_if_empty with storage pandamium:temp namehome_warn
execute if score <namehome.warned> variable matches 1 run return 0
execute store result storage pandamium:temp namehome_toggle.home int 1 run scoreboard players get @s namehome.target
execute if score @s namehome matches -10 run data modify storage pandamium:temp namehome_toggle.key set value "bold"
execute if score @s namehome matches -11 run data modify storage pandamium:temp namehome_toggle.key set value "italic"
execute if score @s namehome matches -12 run data modify storage pandamium:temp namehome_toggle.key set value "underlined"
execute if score @s namehome matches -13 run data modify storage pandamium:temp namehome_toggle.key set value "strikethrough"
function pandamium:triggers/namehome/edit/toggle_line with storage pandamium:temp namehome_toggle
data remove storage pandamium:temp namehome_toggle
# style changes are io-only; persist them
function pandamium:utils/database/players/save
function pandamium:triggers/namehome/edit/show
