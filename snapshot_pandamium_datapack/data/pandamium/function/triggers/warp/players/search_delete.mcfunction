# Removes the last letter and rebuilds the Add Players dialog.
# Arguments: search
$data modify storage pandamium:temp warp_search.search set value "$(search)"
data modify storage pandamium:temp warp_search.search set string storage pandamium:temp warp_search.search 0 -1
execute store result storage pandamium:temp warp_search.owner int 1 run scoreboard players get @s id
function pandamium:triggers/warp/players/show_impl with storage pandamium:temp warp_search
