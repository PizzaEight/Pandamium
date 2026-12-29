#> Builds namehome_hex "#RRGGBB" from <home.r>/<home.g>/<home.b> (0..255).
execute store result storage pandamium:temp namehome_rgb.red int 1 run scoreboard players get <home.r> variable
execute store result storage pandamium:temp namehome_rgb.green int 1 run scoreboard players get <home.g> variable
execute store result storage pandamium:temp namehome_rgb.blue int 1 run scoreboard players get <home.b> variable
function pandamium:triggers/namehome/edit/rgb_concat with storage pandamium:temp namehome_rgb
data modify storage pandamium:temp namehome_hex set from storage pandamium:temp namehome_rgb.color
data remove storage pandamium:temp namehome_rgb
