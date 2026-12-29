#> Joins the looked-up segments into one hex.
# Arguments: red_seg, green_seg, blue_seg
$data modify storage pandamium:temp namehome_rgb.color set value "#$(red_seg)$(green_seg)$(blue_seg)"
