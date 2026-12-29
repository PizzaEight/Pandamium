# Clears all styles + color from the caller's LAST line, then returns to the open editor.
# One-shot action: flattens gradient/rainbow first, then removes every style/color key entirely.
# If no editable line exists, just rebuilds the editor unchanged.
execute store result storage pandamium:temp warp_line.owner int 1 run scoreboard players get @s id
data modify storage pandamium:temp warp_line.path set value "name"
data modify storage pandamium:temp warp_line.min set value 2
execute if score @s warp.mode matches 1 run data modify storage pandamium:temp warp_line.path set value "description"
execute if score @s warp.mode matches 1 run data modify storage pandamium:temp warp_line.min set value 2
function pandamium:triggers/warp/style/clear_line with storage pandamium:temp warp_line
execute if score @s warp.mode matches 1 run return run function pandamium:triggers/warp/description/show
function pandamium:triggers/warp/name/show
