# Tints the staged Gradient toggle button with the picked first color.
# Reads warp.grad1 (color id 1..45) via the shared hex table.
execute store result score <warp.gid> variable run scoreboard players get @s warp.grad1
function pandamium:triggers/warp/style/grad_id_to_hex
data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.body[-1].contents[2].color set from storage pandamium:temp warp_hex
