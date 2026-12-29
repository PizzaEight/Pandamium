# Applies a style toggle to the LAST line, then returns to the open editor.
# -10=bold, -11=italic, -12=underline, -13=strikethrough.
# Decided from the line's first entry: present -> removed entirely; absent -> set true.
data modify storage pandamium:temp warp_toggle set value {path:"name",min:2}
execute if score @s warp.mode matches 1 run data modify storage pandamium:temp warp_toggle set value {path:"description",min:2}
execute store result storage pandamium:temp warp_toggle.owner int 1 run scoreboard players get @s id
execute if score @s warp matches -10 run data modify storage pandamium:temp warp_toggle.key set value "bold"
execute if score @s warp matches -11 run data modify storage pandamium:temp warp_toggle.key set value "italic"
execute if score @s warp matches -12 run data modify storage pandamium:temp warp_toggle.key set value "underlined"
data modify storage pandamium:temp warp_toggle.title set value "Name Warp"
data modify storage pandamium:temp warp_toggle.command set value "trigger warp set -3"
execute if score @s warp.mode matches 1 run data modify storage pandamium:temp warp_toggle.title set value "Description"
execute if score @s warp.mode matches 1 run data modify storage pandamium:temp warp_toggle.command set value "trigger warp set -6"
scoreboard players set <warp.warned> variable 0
function pandamium:triggers/warp/style/warn_if_empty with storage pandamium:temp warp_toggle
execute if score <warp.warned> variable matches 1 run return 0
function pandamium:triggers/warp/style/toggle_line with storage pandamium:temp warp_toggle
execute if score @s warp.mode matches 1 run return run function pandamium:triggers/warp/description/show
function pandamium:triggers/warp/name/show
