# context: positioned at the targeted sign, as the source player, so the side is resolved from their look direction.
scoreboard players set <sign_font.front> variable 1
execute if block ~ ~ ~ #pandamium:all_wall_signs store result score <sign_font.front> variable run function pandamium:triggers/sign_font/get_facing_signs_side
execute if block ~ ~ ~ #pandamium:rotation_signs store result score <sign_font.front> variable run function pandamium:triggers/sign_font/get_rotation_signs_side
execute if score <sign_font.front> variable matches 1 run data modify storage pandamium:temp sign_font.line_texts set from block ~ ~ ~ front_text.messages
execute if score <sign_font.front> variable matches 0 run data modify storage pandamium:temp sign_font.line_texts set from block ~ ~ ~ back_text.messages
execute if score <sign_font.front> variable matches 1 run data modify storage pandamium:temp sign_font.line_color set from block ~ ~ ~ front_text.color
execute if score <sign_font.front> variable matches 0 run data modify storage pandamium:temp sign_font.line_color set from block ~ ~ ~ back_text.color
scoreboard players set <sign_font.no_sign> variable 0