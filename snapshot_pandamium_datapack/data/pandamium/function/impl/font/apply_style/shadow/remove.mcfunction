# Removes the shadow colour from the line (parent and per-char) so the vanilla default shadow returns.
execute if data storage pandamium:text result.shadow_color run data remove storage pandamium:text result.shadow_color
execute if data storage pandamium:temp shadow_queue run data remove storage pandamium:temp shadow_queue
data modify storage pandamium:temp shadow_op set value {mode:"remove"}
function pandamium:impl/font/apply_style/shadow/extra_loop
return 1