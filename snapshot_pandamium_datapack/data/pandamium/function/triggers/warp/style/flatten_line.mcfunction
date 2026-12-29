# Flattens the LAST line to a single {text} entry, keeping its style flags (clear/color style: single targets only).
# Drops any per-char colors/extra so new solid formatting can apply cleanly.
# Arguments: owner, path, min
scoreboard players set <warp.line_count> variable 0
$execute store result score <warp.line_count> variable run data get storage pandamium:global player_warps[{owner:$(owner)}].$(path)
$scoreboard players set <warp.line_min> variable $(min)
execute if score <warp.line_count> variable < <warp.line_min> variable run return 0
# full-line text read: concatenate every entry's .text (flattening a gradient line keeps its whole text)
$data modify storage pandamium:temp warp_text_call set value {owner:$(owner),path:"$(path)"}
function pandamium:triggers/warp/style/read_line_text with storage pandamium:temp warp_text_call
data modify storage pandamium:temp warp_flat.text set from storage pandamium:temp warp_text
# capture style flags from the line's first entry
data modify storage pandamium:temp warp_flat.entry set value {}
data modify storage pandamium:temp warp_flat.entry.text set string storage pandamium:temp warp_flat.text
$execute if data storage pandamium:global player_warps[{owner:$(owner)}].$(path)[-1][0].bold run data modify storage pandamium:temp warp_flat.entry.bold set value true
$execute if data storage pandamium:global player_warps[{owner:$(owner)}].$(path)[-1][0].italic run data modify storage pandamium:temp warp_flat.entry.italic set value true
$execute if data storage pandamium:global player_warps[{owner:$(owner)}].$(path)[-1][0].underlined run data modify storage pandamium:temp warp_flat.entry.underlined set value true
$execute if data storage pandamium:global player_warps[{owner:$(owner)}].$(path)[-1][0].strikethrough run data modify storage pandamium:temp warp_flat.entry.strikethrough set value true
# rebuild the line as one plain entry (single-target reset + single append, like color)
$data modify storage pandamium:temp warp_flat_write set value {owner:$(owner),path:"$(path)"}
data modify storage pandamium:temp warp_flat_write.entry set from storage pandamium:temp warp_flat.entry
function pandamium:triggers/warp/style/flatten_write with storage pandamium:temp warp_flat_write
data remove storage pandamium:temp warp_flat
data remove storage pandamium:temp warp_flat_write
