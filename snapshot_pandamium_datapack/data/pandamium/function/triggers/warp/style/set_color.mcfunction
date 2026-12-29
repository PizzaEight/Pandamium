# DEAD (legacy dialog hook): colors now apply retroactively to the LAST line via apply_color.
# Kept as a no-op rebuild so stale calls can't corrupt state.
execute if score @s warp.mode matches 1 run return run function pandamium:triggers/warp/description/show
function pandamium:triggers/warp/name/show

