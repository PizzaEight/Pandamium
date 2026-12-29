# Writes one plain name line to the owner's warp as a single `[{text:"..."}]` group.
# No style/color keys are written here: styling is retroactive via style/color/gradient/rainbow buttons.
# The name always starts with a leading "" (style-reset sentinel: never counted, never removed).
# Arguments: owner, name
$execute unless data storage pandamium:global player_warps[{owner:$(owner)}].name[0] run data modify storage pandamium:global player_warps[{owner:$(owner)}].name set value [""]
$data modify storage pandamium:global player_warps[{owner:$(owner)}].name append value [{text:"$(name)"}]
data remove storage pandamium:temp warp_input
# duplicate-name ID suffix: count OTHER warps with the same plain_name; this warp's
# duplicate index = that count + 1, stored as name_dup and shown as -2, -3, ... in the ID
# (only meaningful for named warps; recomputed on every name change)
$data modify storage pandamium:temp warp_dup_check set value {owner:$(owner)}
# mode persists across Add Line (rebuilds); staged gradient picks are one-shot and clear here
scoreboard players set @s warp.grad1 0
scoreboard players set @s warp.grad2 0
scoreboard players set @s warp.grad_pick 0
# refresh the dynamic warp trigger (the alias may have changed)
$data modify storage pandamium:temp warp_ensure set value {owner:$(owner)}
function pandamium:impl/warp_triggers/ensure/main with storage pandamium:temp warp_ensure
function pandamium:triggers/warp/name/show
