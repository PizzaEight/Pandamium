function pandamium:utils/raycast/to_block
execute positioned as @s unless block ~ ~ ~ #all_signs as @a[tag=source,limit=1] if score @s font.dialog_active matches 1 run return run function pandamium:triggers/font_dialog/sign_warning {text:"You are not looking at a sign!"}
execute positioned as @s unless block ~ ~ ~ #all_signs run tellraw @a[tag=source,limit=1] [{text:"[Sign Font]",color:"dark_red"},{text:" You are not looking at a sign!",color:"red"}]
execute positioned as @s unless block ~ ~ ~ #all_signs run return run function pandamium:utils/kill_technical_entity_discretely
execute positioned as @s as @a[tag=source,limit=1] run function pandamium:triggers/sign_font/at_block
function pandamium:utils/kill_technical_entity_discretely
