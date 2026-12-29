# Applies an item_font-style rainbow gradient to the LAST line, then returns to editor.
# One-shot action: never a selected mode.
execute store result storage pandamium:temp warp_line.owner int 1 run scoreboard players get @s id
data modify storage pandamium:temp warp_line.path set value "name"
data modify storage pandamium:temp warp_line.min set value 2
execute if score @s warp.mode matches 1 run data modify storage pandamium:temp warp_line.path set value "description"
execute if score @s warp.mode matches 1 run data modify storage pandamium:temp warp_line.min set value 2
data modify storage pandamium:temp warp_line.title set value "Name Warp"
data modify storage pandamium:temp warp_line.command set value "trigger warp set -3"
execute if score @s warp.mode matches 1 run data modify storage pandamium:temp warp_line.title set value "Description"
execute if score @s warp.mode matches 1 run data modify storage pandamium:temp warp_line.command set value "trigger warp set -6"
scoreboard players set <warp.warned> variable 0
function pandamium:triggers/warp/style/warn_if_empty with storage pandamium:temp warp_line
execute if score <warp.warned> variable matches 1 run return 0
function pandamium:triggers/warp/style/rainbow_apply with storage pandamium:temp warp_line
scoreboard players set @s warp.grad1 0
scoreboard players set @s warp.grad2 0
scoreboard players set @s warp.grad_pick 0
execute if score @s warp.mode matches 1 run return run function pandamium:triggers/warp/description/show
function pandamium:triggers/warp/name/show
