# Rebuilds the Add Players dialog with a new database search prefix.
# Arguments: search
$data modify storage pandamium:temp warp_search.search set value "$(search)"
execute store result storage pandamium:temp warp_search.owner int 1 run scoreboard players get @s id
function pandamium:triggers/warp/players/show_impl with storage pandamium:temp warp_search
