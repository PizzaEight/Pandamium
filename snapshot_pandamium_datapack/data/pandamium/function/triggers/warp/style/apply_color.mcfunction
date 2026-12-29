# Applies a palette swatch from the UNIFIED picker, then returns to editor.
# Single mode (color_mode 0): -100..-144 apply a solid color to the LAST line (clears gradient picks).
# Gradient mode (color_mode 1): -100..-144 feed the two-pick gradient flow instead (first stages, second applies).
# Picking a solid color clears any staged gradient picks.
# Note: there is no -99 swatch (white lives at -114); -99 stays reserved/unused.
execute store result storage pandamium:temp warp_warn.owner int 1 run scoreboard players get @s id
data modify storage pandamium:temp warp_warn.path set value "name"
data modify storage pandamium:temp warp_warn.title set value "Name Warp"
data modify storage pandamium:temp warp_warn.command set value "trigger warp set -3"
execute if score @s warp.mode matches 1 run data modify storage pandamium:temp warp_warn.path set value "description"
execute if score @s warp.mode matches 1 run data modify storage pandamium:temp warp_warn.title set value "Description"
execute if score @s warp.mode matches 1 run data modify storage pandamium:temp warp_warn.command set value "trigger warp set -6"
scoreboard players set <warp.warned> variable 0
function pandamium:triggers/warp/style/warn_if_empty with storage pandamium:temp warp_warn
execute if score <warp.warned> variable matches 1 run return 0
execute if score @s warp.color_mode matches 1 if score @s warp matches -144..-100 run return run function pandamium:triggers/warp/style/stage_or_apply_gradient_unified
execute if score @s warp matches -100 run scoreboard players set @s warp.color 1
execute if score @s warp matches -101 run scoreboard players set @s warp.color 2
execute if score @s warp matches -102 run scoreboard players set @s warp.color 3
execute if score @s warp matches -103 run scoreboard players set @s warp.color 4
execute if score @s warp matches -104 run scoreboard players set @s warp.color 5
execute if score @s warp matches -105 run scoreboard players set @s warp.color 6
execute if score @s warp matches -106 run scoreboard players set @s warp.color 7
execute if score @s warp matches -107 run scoreboard players set @s warp.color 8
execute if score @s warp matches -108 run scoreboard players set @s warp.color 9
execute if score @s warp matches -109 run scoreboard players set @s warp.color 10
execute if score @s warp matches -110 run scoreboard players set @s warp.color 11
execute if score @s warp matches -111 run scoreboard players set @s warp.color 12
execute if score @s warp matches -112 run scoreboard players set @s warp.color 13
execute if score @s warp matches -113 run scoreboard players set @s warp.color 14
execute if score @s warp matches -114 run scoreboard players set @s warp.color 15
execute if score @s warp matches -115 run scoreboard players set @s warp.color 16
execute if score @s warp matches -116 run scoreboard players set @s warp.color 17
execute if score @s warp matches -117 run scoreboard players set @s warp.color 18
execute if score @s warp matches -118 run scoreboard players set @s warp.color 19
execute if score @s warp matches -119 run scoreboard players set @s warp.color 20
execute if score @s warp matches -120 run scoreboard players set @s warp.color 21
execute if score @s warp matches -121 run scoreboard players set @s warp.color 22
execute if score @s warp matches -122 run scoreboard players set @s warp.color 23
execute if score @s warp matches -123 run scoreboard players set @s warp.color 24
execute if score @s warp matches -124 run scoreboard players set @s warp.color 25
execute if score @s warp matches -125 run scoreboard players set @s warp.color 26
execute if score @s warp matches -126 run scoreboard players set @s warp.color 27
execute if score @s warp matches -127 run scoreboard players set @s warp.color 28
execute if score @s warp matches -128 run scoreboard players set @s warp.color 29
execute if score @s warp matches -129 run scoreboard players set @s warp.color 30
execute if score @s warp matches -130 run scoreboard players set @s warp.color 31
execute if score @s warp matches -131 run scoreboard players set @s warp.color 32
execute if score @s warp matches -132 run scoreboard players set @s warp.color 33
execute if score @s warp matches -133 run scoreboard players set @s warp.color 34
execute if score @s warp matches -134 run scoreboard players set @s warp.color 35
execute if score @s warp matches -135 run scoreboard players set @s warp.color 36
execute if score @s warp matches -136 run scoreboard players set @s warp.color 37
execute if score @s warp matches -137 run scoreboard players set @s warp.color 38
execute if score @s warp matches -138 run scoreboard players set @s warp.color 39
execute if score @s warp matches -139 run scoreboard players set @s warp.color 40
execute if score @s warp matches -140 run scoreboard players set @s warp.color 41
execute if score @s warp matches -141 run scoreboard players set @s warp.color 42
execute if score @s warp matches -142 run scoreboard players set @s warp.color 43
execute if score @s warp matches -143 run scoreboard players set @s warp.color 44
scoreboard players set @s warp.grad1 0
scoreboard players set @s warp.grad2 0
scoreboard players set @s warp.grad_pick 0
# retroactive: apply the picked solid color to the LAST line (flattens gradient/rainbow lines first)
function pandamium:triggers/warp/style/get_color
execute store result storage pandamium:temp warp_line.owner int 1 run scoreboard players get @s id
data modify storage pandamium:temp warp_line.path set value "name"
data modify storage pandamium:temp warp_line.min set value 2
execute if score @s warp.mode matches 1 run data modify storage pandamium:temp warp_line.path set value "description"
execute if score @s warp.mode matches 1 run data modify storage pandamium:temp warp_line.min set value 2
function pandamium:triggers/warp/style/color_apply with storage pandamium:temp warp_line
execute if score @s warp.mode matches 1 run return run function pandamium:triggers/warp/description/show
function pandamium:triggers/warp/name/show
