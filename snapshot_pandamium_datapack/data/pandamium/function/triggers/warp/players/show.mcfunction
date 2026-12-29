# Shows the Add Players trusted-list editor.
execute store result storage pandamium:temp warp.owner int 1 run scoreboard players get @s id
data modify storage pandamium:temp warp_search set value {search:""}
data modify storage pandamium:temp warp_search.owner set from storage pandamium:temp warp.owner
function pandamium:triggers/warp/players/show_impl with storage pandamium:temp warp_search
