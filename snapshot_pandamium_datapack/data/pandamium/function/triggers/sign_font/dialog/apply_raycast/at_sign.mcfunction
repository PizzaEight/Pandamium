# context: positioned at the targeted sign, as the source player, so the side is resolved from their look direction.
scoreboard players set <sign_dialog.front> variable 1
execute if block ~ ~ ~ #pandamium:all_wall_signs store result score <sign_dialog.front> variable run function pandamium:triggers/sign_font/get_facing_signs_side
execute if block ~ ~ ~ #pandamium:rotation_signs store result score <sign_dialog.front> variable run function pandamium:triggers/sign_font/get_rotation_signs_side
# Write the typed text to the selected line, recording whether it actually changed it. The store sits
# in a nested `execute if ... run`, so branches whose condition fails never touch <sign_dialog.changed>
# (a flat `if ... store success` would store 0 over a previous 1).
scoreboard players set <sign_dialog.changed> variable 0
scoreboard players set <sign_dialog.changed0> variable 0
scoreboard players set <sign_dialog.changed1> variable 0
scoreboard players set <sign_dialog.changed2> variable 0
scoreboard players set <sign_dialog.changed3> variable 0
execute if score <sign_dialog.front> variable matches 1 if score @s sign_font.field matches 1 run execute store success score <sign_dialog.changed> variable run data modify block ~ ~ ~ front_text.messages[0] set from storage pandamium:temp sign_dialog.text
execute if score <sign_dialog.front> variable matches 1 if score @s sign_font.field matches 2 run execute store success score <sign_dialog.changed> variable run data modify block ~ ~ ~ front_text.messages[1] set from storage pandamium:temp sign_dialog.text
execute if score <sign_dialog.front> variable matches 1 if score @s sign_font.field matches 3 run execute store success score <sign_dialog.changed> variable run data modify block ~ ~ ~ front_text.messages[2] set from storage pandamium:temp sign_dialog.text
execute if score <sign_dialog.front> variable matches 1 if score @s sign_font.field matches 4 run execute store success score <sign_dialog.changed> variable run data modify block ~ ~ ~ front_text.messages[3] set from storage pandamium:temp sign_dialog.text
# All Lines: the same text/style goes to every line of this side (changed = any line changed). Each
# per-line store accumulates into a temp score first, so one unchanged line cannot erase another's 1.
execute if score <sign_dialog.front> variable matches 0 if score @s sign_font.field matches 1 run execute store success score <sign_dialog.changed> variable run data modify block ~ ~ ~ back_text.messages[0] set from storage pandamium:temp sign_dialog.text
execute if score <sign_dialog.front> variable matches 0 if score @s sign_font.field matches 2 run execute store success score <sign_dialog.changed> variable run data modify block ~ ~ ~ back_text.messages[1] set from storage pandamium:temp sign_dialog.text
execute if score <sign_dialog.front> variable matches 0 if score @s sign_font.field matches 3 run execute store success score <sign_dialog.changed> variable run data modify block ~ ~ ~ back_text.messages[2] set from storage pandamium:temp sign_dialog.text
execute if score <sign_dialog.front> variable matches 0 if score @s sign_font.field matches 4 run execute store success score <sign_dialog.changed> variable run data modify block ~ ~ ~ back_text.messages[3] set from storage pandamium:temp sign_dialog.text
# All Lines: write the same text/style to every line of this side; changed = any line actually changed.
execute if score <sign_dialog.front> variable matches 1 if score @s sign_font.field matches 5 run execute store success score <sign_dialog.changed0> variable run data modify block ~ ~ ~ front_text.messages[0] set from storage pandamium:temp sign_dialog.text
execute if score <sign_dialog.front> variable matches 1 if score @s sign_font.field matches 5 run execute store success score <sign_dialog.changed1> variable run data modify block ~ ~ ~ front_text.messages[1] set from storage pandamium:temp sign_dialog.text
execute if score <sign_dialog.front> variable matches 1 if score @s sign_font.field matches 5 run execute store success score <sign_dialog.changed2> variable run data modify block ~ ~ ~ front_text.messages[2] set from storage pandamium:temp sign_dialog.text
execute if score <sign_dialog.front> variable matches 1 if score @s sign_font.field matches 5 run execute store success score <sign_dialog.changed3> variable run data modify block ~ ~ ~ front_text.messages[3] set from storage pandamium:temp sign_dialog.text
execute if score <sign_dialog.front> variable matches 1 if score @s sign_font.field matches 5 run scoreboard players operation <sign_dialog.changed> variable += <sign_dialog.changed0> variable
execute if score <sign_dialog.front> variable matches 1 if score @s sign_font.field matches 5 run scoreboard players operation <sign_dialog.changed> variable += <sign_dialog.changed1> variable
execute if score <sign_dialog.front> variable matches 1 if score @s sign_font.field matches 5 run scoreboard players operation <sign_dialog.changed> variable += <sign_dialog.changed2> variable
execute if score <sign_dialog.front> variable matches 1 if score @s sign_font.field matches 5 run scoreboard players operation <sign_dialog.changed> variable += <sign_dialog.changed3> variable
execute if score <sign_dialog.front> variable matches 0 if score @s sign_font.field matches 5 run execute store success score <sign_dialog.changed0> variable run data modify block ~ ~ ~ back_text.messages[0] set from storage pandamium:temp sign_dialog.text
execute if score <sign_dialog.front> variable matches 0 if score @s sign_font.field matches 5 run execute store success score <sign_dialog.changed1> variable run data modify block ~ ~ ~ back_text.messages[1] set from storage pandamium:temp sign_dialog.text
execute if score <sign_dialog.front> variable matches 0 if score @s sign_font.field matches 5 run execute store success score <sign_dialog.changed2> variable run data modify block ~ ~ ~ back_text.messages[2] set from storage pandamium:temp sign_dialog.text
execute if score <sign_dialog.front> variable matches 0 if score @s sign_font.field matches 5 run execute store success score <sign_dialog.changed3> variable run data modify block ~ ~ ~ back_text.messages[3] set from storage pandamium:temp sign_dialog.text
execute if score <sign_dialog.front> variable matches 0 if score @s sign_font.field matches 5 run scoreboard players operation <sign_dialog.changed> variable += <sign_dialog.changed0> variable
execute if score <sign_dialog.front> variable matches 0 if score @s sign_font.field matches 5 run scoreboard players operation <sign_dialog.changed> variable += <sign_dialog.changed1> variable
execute if score <sign_dialog.front> variable matches 0 if score @s sign_font.field matches 5 run scoreboard players operation <sign_dialog.changed> variable += <sign_dialog.changed2> variable
execute if score <sign_dialog.front> variable matches 0 if score @s sign_font.field matches 5 run scoreboard players operation <sign_dialog.changed> variable += <sign_dialog.changed3> variable
# Success feedback: playsound + edit particles, only when the text actually changed.
execute if score <sign_dialog.changed> variable matches 1 run function pandamium:triggers/sign_font/dialog/change_feedback
#