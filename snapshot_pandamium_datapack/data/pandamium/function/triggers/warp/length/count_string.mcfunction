# Counts chars in pandamium:temp warp_len.str into <warp.len> variable.
scoreboard players set <warp.len> variable 0
data modify storage pandamium:temp warp_len.work set from storage pandamium:temp warp_len.str
function pandamium:triggers/warp/length/count_string_loop
