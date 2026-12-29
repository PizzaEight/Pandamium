#> Loop: strip first char until empty.
execute unless data storage pandamium:temp namehome_len{work:""} run scoreboard players add <home.len> variable 1
execute unless data storage pandamium:temp namehome_len{work:""} run data modify storage pandamium:temp namehome_len.work set string storage pandamium:temp namehome_len.work 1
execute unless data storage pandamium:temp namehome_len{work:""} run function pandamium:triggers/namehome/edit/count_string_loop
