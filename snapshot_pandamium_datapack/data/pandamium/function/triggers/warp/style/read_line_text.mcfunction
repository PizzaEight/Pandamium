# Reads the full text of the LAST line by concatenating every entry's .text.
# `set from ...[].text` can't collect multi-matches into one value, so the entry list is copied whole,
# then iterated (each .text appended individually) and joined via do:str/join.
# Arguments: owner, path. Output: pandamium:temp warp_text (string).
execute if data storage pandamium:temp warp_text_entries run data remove storage pandamium:temp warp_text_entries
$data modify storage pandamium:temp warp_text_entries set from storage pandamium:global player_warps[{owner:$(owner)}].$(path)[-1]
data modify storage pandamium:temp warp_text_texts set value []
function pandamium:triggers/warp/style/read_line_text_loop
data modify storage do:io input set from storage pandamium:temp warp_text_texts
function do:str/join
data modify storage pandamium:temp warp_text set from storage do:io output
execute if data storage pandamium:temp warp_text_entries run data remove storage pandamium:temp warp_text_entries
execute if data storage pandamium:temp warp_text_texts run data remove storage pandamium:temp warp_text_texts