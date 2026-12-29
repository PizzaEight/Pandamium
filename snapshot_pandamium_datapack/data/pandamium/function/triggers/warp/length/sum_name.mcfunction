# Sums text lengths of pandamium:temp warp_entry.name into <warp.used> variable.
# Flattens the nested `[{...}]` line groups to a flat component list first.
scoreboard players set <warp.used> variable 0
data modify storage pandamium:temp warp_len.list set value []
execute if data storage pandamium:temp warp_entry.name[0] run data modify storage pandamium:temp warp_len.list append from storage pandamium:temp warp_entry.name[][]
function pandamium:triggers/warp/length/sum_name_loop
