# Adds the selected or typed username to the warp trusted list.
# Arguments: name, search
$data modify storage pandamium:temp warp_input.username set value "$(name)"
$data modify storage pandamium:temp warp_input.search set value "$(search)"
execute store result storage pandamium:temp warp_input.owner int 1 run scoreboard players get @s id
data modify storage do:io input set from storage pandamium:temp warp_input.username
function do:str/lower
data modify storage pandamium:temp warp_input.lowercase_username set from storage do:io output
function pandamium:utils/database/players/load/from_lowercase_username with storage pandamium:temp warp_input
execute unless data storage pandamium.db.players:io selected.entry run return run function pandamium:triggers/warp/players/warning
execute store result storage pandamium:temp warp_input.target int 1 run data get storage pandamium.db.players:io selected.entry.id
function pandamium:triggers/warp/players/add_impl with storage pandamium:temp warp_input
