# Sums text lengths of pandamium:temp warp_entry.description into <warp.used> variable.
# Flattens the nested `[{...}]` line groups to a flat component list first.
scoreboard players set <warp.used> variable 0
data modify storage pandamium:temp warp_len.list set value []
execute if data storage pandamium:temp warp_entry.description[1] run data modify storage pandamium:temp warp_len.list append from storage pandamium:temp warp_entry.description[][]
function pandamium:triggers/warp/length/sum_description_loop
