# Appends typed text to the warp description as a plain (unstyled) line.
# Styling happens retroactively via the style/color/gradient/rainbow buttons.
# Arguments: name
$data modify storage pandamium:temp warp_input.name set value "$(name)"
execute store result storage pandamium:temp warp_input.owner int 1 run scoreboard players get @s id
execute if data storage pandamium:temp warp_input{name:""} run return run function pandamium:triggers/warp/name/warning
function pandamium:triggers/warp/description/add_impl with storage pandamium:temp warp_input
