# Runs shadow/extra_op on every entry of pandamium:text result.extra, preserving order.
execute unless data storage pandamium:text result.extra[0] run return 0
data modify storage pandamium:temp shadow_entry set from storage pandamium:text result.extra[0]
data remove storage pandamium:text result.extra[0]
function pandamium:impl/font/apply_style/shadow/extra_op
data modify storage pandamium:temp shadow_queue append from storage pandamium:temp shadow_entry
execute if data storage pandamium:text result.extra[0] run function pandamium:impl/font/apply_style/shadow/extra_loop
data modify storage pandamium:text result.extra append from storage pandamium:temp shadow_queue[0]
data remove storage pandamium:temp shadow_queue[0]