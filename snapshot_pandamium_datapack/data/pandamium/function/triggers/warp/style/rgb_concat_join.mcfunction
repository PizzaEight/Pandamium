# Joins the looked-up segments into one hex (clear/color style: temp scratch).
# Arguments: red_seg, green_seg, blue_seg
$data modify storage pandamium:temp warp_rgb.color set value "#$(red_seg)$(green_seg)$(blue_seg)"
