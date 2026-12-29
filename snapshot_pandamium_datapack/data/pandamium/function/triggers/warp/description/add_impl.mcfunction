# Writes one plain description line after the leading empty style-reset sentinel.
# No style/color keys are written here: styling is retroactive via style/color/gradient/rainbow buttons.
# Arguments: owner, name
function pandamium:triggers/warp/description/ensure_sentinel with storage pandamium:temp warp_input
$data modify storage pandamium:global player_warps[{owner:$(owner)}].description append value [{text:"$(name)"}]
data remove storage pandamium:temp warp_input
# mode persists across Add Line (rebuilds); staged gradient picks are one-shot and clear here
scoreboard players set @s warp.grad1 0
scoreboard players set @s warp.grad2 0
scoreboard players set @s warp.grad_pick 0
function pandamium:triggers/warp/description/show
