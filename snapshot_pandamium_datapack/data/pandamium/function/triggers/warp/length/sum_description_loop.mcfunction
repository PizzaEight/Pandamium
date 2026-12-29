execute unless data storage pandamium:temp warp_len.list[0] run return 0
execute unless data storage pandamium:temp warp_len.list[0].text run data remove storage pandamium:temp warp_len.list[0]
execute unless data storage pandamium:temp warp_len.list[0] run return 0
data modify storage pandamium:temp warp_len.str set from storage pandamium:temp warp_len.list[0].text
function pandamium:triggers/warp/length/count_string
scoreboard players operation <warp.used> variable += <warp.len> variable
data remove storage pandamium:temp warp_len.list[0]
function pandamium:triggers/warp/length/sum_description_loop
