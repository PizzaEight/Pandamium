# Appends typed text to the home name as a plain (unstyled) segment.
# Styling happens retroactively via the style/color buttons.
# Arguments: name
$data modify storage pandamium:temp namehome_input.name set value "$(name)"
execute store result storage pandamium:temp namehome_input.home int 1 run scoreboard players get @s namehome.target
execute if data storage pandamium:temp namehome_input{name:""} run return run function pandamium:triggers/namehome/edit/warning
function pandamium:utils/database/players/load/self
function pandamium:triggers/namehome/edit/add_impl with storage pandamium:temp namehome_input
