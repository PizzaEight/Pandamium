#> Counts chars in pandamium:temp namehome_len.str into <home.len> variable.
scoreboard players set <home.len> variable 0
data modify storage pandamium:temp namehome_len.work set from storage pandamium:temp namehome_len.str
function pandamium:triggers/namehome/edit/count_string_loop
