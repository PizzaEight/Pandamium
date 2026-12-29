# Builds warp_hex "#RRGGBB" from <warp.r>/<warp.g>/<warp.b> (0..255).
# Uses pandamium:temp scratch (clear/color style) so concurrent dialogs can't clobber the lookup.
execute store result storage pandamium:temp warp_rgb.red int 1 run scoreboard players get <warp.r> variable
execute store result storage pandamium:temp warp_rgb.green int 1 run scoreboard players get <warp.g> variable
execute store result storage pandamium:temp warp_rgb.blue int 1 run scoreboard players get <warp.b> variable
function pandamium:triggers/warp/style/rgb_concat with storage pandamium:temp warp_rgb
data modify storage pandamium:temp warp_hex set from storage pandamium:temp warp_rgb.color
data remove storage pandamium:temp warp_rgb
