#> Concatenates one "#RRGGBB" hex from int args.
# Arguments: red, green, blue (0..255 ints into pandamium:dictionary hex_colour_segments)
$data modify storage pandamium:temp namehome_rgb.red_seg set from storage pandamium:dictionary hex_colour_segments[$(red)]
$data modify storage pandamium:temp namehome_rgb.green_seg set from storage pandamium:dictionary hex_colour_segments[$(green)]
$data modify storage pandamium:temp namehome_rgb.blue_seg set from storage pandamium:dictionary hex_colour_segments[$(blue)]
function pandamium:triggers/namehome/edit/rgb_concat_join with storage pandamium:temp namehome_rgb
