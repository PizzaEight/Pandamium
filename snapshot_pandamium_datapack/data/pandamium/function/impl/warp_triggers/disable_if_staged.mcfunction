#> Disables the warp alias flag for the player staged in
# `pandamium:temp warp_dis` (alias may be absent when no trigger exists).
execute unless data storage pandamium:temp warp_dis.alias run return 0
function pandamium:impl/warp_triggers/disable_for with storage pandamium:temp warp_dis
