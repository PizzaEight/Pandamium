# DEAD (legacy -145..-188 staged-gradient flow): unified palette now routes -100..-144 through
# `stage_or_apply_gradient_unified` instead. Kept as a no-op rebuild so stale clicks can't corrupt state.
execute if score @s warp.mode matches 1 run return run function pandamium:triggers/warp/description/show
function pandamium:triggers/warp/name/show