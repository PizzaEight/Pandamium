#> Tints the staged Gradient toggle button with the picked first color.
# Reads namehome.grad1 (color id 1..44) via the shared hex table.
execute store result score <home.gid> variable run scoreboard players get @s namehome.grad1
function pandamium:triggers/namehome/edit/grad_id_to_hex
data modify storage pandamium:local functions."pandamium:triggers/namehome/*".dialog.body[-1].contents[2].color set from storage pandamium:temp namehome_hex
