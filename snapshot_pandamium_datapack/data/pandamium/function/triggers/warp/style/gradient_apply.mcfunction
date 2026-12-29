# Applies the staged gradient (warp.grad1/grad2) to the LAST line, item_font style (clear/color style: single targets only).
# Arguments: owner, path, min
scoreboard players set <warp.line_count> variable 0
$execute store result score <warp.line_count> variable run data get storage pandamium:global player_warps[{owner:$(owner)}].$(path)
$scoreboard players set <warp.line_min> variable $(min)
execute if score <warp.line_count> variable < <warp.line_min> variable run return 0
# full-line text read: concatenate every entry's .text (single-entry and multi-entry gradient lines both correct)
$data modify storage pandamium:temp warp_text_call set value {owner:$(owner),path:"$(path)"}
function pandamium:triggers/warp/style/read_line_text with storage pandamium:temp warp_text_call
data modify storage pandamium:temp warp_grad.work set from storage pandamium:temp warp_text
data remove storage pandamium:temp warp_input
data modify storage pandamium:temp warp_input set value {}
$execute if data storage pandamium:global player_warps[{owner:$(owner)}].$(path)[-1][0].bold run data modify storage pandamium:temp warp_input.bold set value true
$execute if data storage pandamium:global player_warps[{owner:$(owner)}].$(path)[-1][0].italic run data modify storage pandamium:temp warp_input.italic set value true
$execute if data storage pandamium:global player_warps[{owner:$(owner)}].$(path)[-1][0].underlined run data modify storage pandamium:temp warp_input.underlined set value true
$execute if data storage pandamium:global player_warps[{owner:$(owner)}].$(path)[-1][0].strikethrough run data modify storage pandamium:temp warp_input.strikethrough set value true
function pandamium:triggers/warp/style/gradient_resolve
data modify storage pandamium:temp warp_grad.out set value []
scoreboard players set <warp.i> variable 0
execute store result score <warp.max> variable run data get storage pandamium:temp warp_grad.work
scoreboard players remove <warp.max> variable 1
execute if score <warp.max> variable matches ..-1 run scoreboard players set <warp.max> variable 0
function pandamium:triggers/warp/style/gradient_loop
# single-target write-back: reset line, then append entries one at a time (no [] multi-append)
$data modify storage pandamium:temp warp_write set value {owner:$(owner),path:"$(path)"}
data modify storage pandamium:temp warp_write.out set from storage pandamium:temp warp_grad.out
function pandamium:triggers/warp/style/write_line_entries with storage pandamium:temp warp_write
data remove storage pandamium:temp warp_grad
data remove storage pandamium:temp warp_input
data remove storage pandamium:temp warp_write
