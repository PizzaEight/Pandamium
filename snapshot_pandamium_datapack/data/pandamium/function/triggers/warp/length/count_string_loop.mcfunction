# Loop: strip first char until empty.
execute unless data storage pandamium:temp warp_len{work:""} run scoreboard players add <warp.len> variable 1
execute unless data storage pandamium:temp warp_len{work:""} run data modify storage pandamium:temp warp_len.work set string storage pandamium:temp warp_len.work 1
execute unless data storage pandamium:temp warp_len{work:""} run function pandamium:triggers/warp/length/count_string_loop
