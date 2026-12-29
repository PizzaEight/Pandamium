# Computes the plain_name for the warp name segments staged in
# `pandamium:temp warp_input.name` (same pipeline as homes).
# Writes `pandamium:temp warp_input.plain_name` (string) and the
# `<warp.named>` score (1 when at least one real name segment exists).
data modify storage pandamium:temp namehome_plain.segments set value []
execute if data storage pandamium:temp warp_input.name[0] run data modify storage pandamium:temp namehome_plain.segments set from storage pandamium:temp warp_input.name
data modify storage pandamium:temp namehome_plain.result set value []
function pandamium:triggers/namehome/edit/plain_segment_loop
data modify storage do:io input set from storage pandamium:temp namehome_plain.result
function do:str/join
data modify storage do:io input set from storage do:io output
function do:str/alphanumeric
data modify storage pandamium:temp warp_input.plain_name set from storage do:io output
data remove storage pandamium:temp namehome_plain
scoreboard players set <warp.named> variable 0
execute unless data storage pandamium:temp warp_input.plain_name run return 0
execute unless data storage pandamium:temp warp_input{plain_name:""} run scoreboard players set <warp.named> variable 1
