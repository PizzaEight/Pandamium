#> Applies a palette swatch from the UNIFIED picker, then returns to editor.
# ensure the player's entry is in io (a previous action's save may have cleared it)
execute unless data storage pandamium.db.players:io selected.entry run function pandamium:utils/database/players/load/self
execute store result storage pandamium:temp namehome_warn.home int 1 run scoreboard players get @s namehome.target
scoreboard players set <namehome.warned> variable 0
function pandamium:triggers/namehome/edit/warn_if_empty with storage pandamium:temp namehome_warn
execute if score <namehome.warned> variable matches 1 run return 0
# Single mode (color_mode 0): -100..-143 apply a solid color to the LAST segment (clears gradient picks).
# Gradient mode (color_mode 1): -100..-143 feed the two-pick gradient flow instead.
execute if score @s namehome.color_mode matches 1 if score @s namehome matches -143..-100 run return run function pandamium:triggers/namehome/edit/stage_or_apply_gradient_unified
execute if score @s namehome matches -100 run scoreboard players set @s namehome.color 1
execute if score @s namehome matches -101 run scoreboard players set @s namehome.color 2
execute if score @s namehome matches -102 run scoreboard players set @s namehome.color 3
execute if score @s namehome matches -103 run scoreboard players set @s namehome.color 4
execute if score @s namehome matches -104 run scoreboard players set @s namehome.color 5
execute if score @s namehome matches -105 run scoreboard players set @s namehome.color 6
execute if score @s namehome matches -106 run scoreboard players set @s namehome.color 7
execute if score @s namehome matches -107 run scoreboard players set @s namehome.color 8
execute if score @s namehome matches -108 run scoreboard players set @s namehome.color 9
execute if score @s namehome matches -109 run scoreboard players set @s namehome.color 10
execute if score @s namehome matches -110 run scoreboard players set @s namehome.color 11
execute if score @s namehome matches -111 run scoreboard players set @s namehome.color 12
execute if score @s namehome matches -112 run scoreboard players set @s namehome.color 13
execute if score @s namehome matches -113 run scoreboard players set @s namehome.color 14
execute if score @s namehome matches -114 run scoreboard players set @s namehome.color 15
execute if score @s namehome matches -115 run scoreboard players set @s namehome.color 16
execute if score @s namehome matches -116 run scoreboard players set @s namehome.color 17
execute if score @s namehome matches -117 run scoreboard players set @s namehome.color 18
execute if score @s namehome matches -118 run scoreboard players set @s namehome.color 19
execute if score @s namehome matches -119 run scoreboard players set @s namehome.color 20
execute if score @s namehome matches -120 run scoreboard players set @s namehome.color 21
execute if score @s namehome matches -121 run scoreboard players set @s namehome.color 22
execute if score @s namehome matches -122 run scoreboard players set @s namehome.color 23
execute if score @s namehome matches -123 run scoreboard players set @s namehome.color 24
execute if score @s namehome matches -124 run scoreboard players set @s namehome.color 25
execute if score @s namehome matches -125 run scoreboard players set @s namehome.color 26
execute if score @s namehome matches -126 run scoreboard players set @s namehome.color 27
execute if score @s namehome matches -127 run scoreboard players set @s namehome.color 28
execute if score @s namehome matches -128 run scoreboard players set @s namehome.color 29
execute if score @s namehome matches -129 run scoreboard players set @s namehome.color 30
execute if score @s namehome matches -130 run scoreboard players set @s namehome.color 31
execute if score @s namehome matches -131 run scoreboard players set @s namehome.color 32
execute if score @s namehome matches -132 run scoreboard players set @s namehome.color 33
execute if score @s namehome matches -133 run scoreboard players set @s namehome.color 34
execute if score @s namehome matches -134 run scoreboard players set @s namehome.color 35
execute if score @s namehome matches -135 run scoreboard players set @s namehome.color 36
execute if score @s namehome matches -136 run scoreboard players set @s namehome.color 37
execute if score @s namehome matches -137 run scoreboard players set @s namehome.color 38
execute if score @s namehome matches -138 run scoreboard players set @s namehome.color 39
execute if score @s namehome matches -139 run scoreboard players set @s namehome.color 40
execute if score @s namehome matches -140 run scoreboard players set @s namehome.color 41
execute if score @s namehome matches -141 run scoreboard players set @s namehome.color 42
execute if score @s namehome matches -142 run scoreboard players set @s namehome.color 43
execute if score @s namehome matches -143 run scoreboard players set @s namehome.color 44
scoreboard players set @s namehome.grad1 0
scoreboard players set @s namehome.grad2 0
scoreboard players set @s namehome.grad_pick 0
# retroactive: apply the picked solid color to the LAST segment (flattens gradient/rainbow first)
function pandamium:triggers/namehome/edit/get_color
execute store result storage pandamium:temp namehome_line.home int 1 run scoreboard players get @s namehome.target
function pandamium:triggers/namehome/edit/color_apply with storage pandamium:temp namehome_line
data remove storage pandamium:temp namehome_input
# style changes are io-only; persist them
function pandamium:utils/database/players/save
function pandamium:triggers/namehome/edit/show
