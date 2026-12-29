# Compares the four lines of the just-read side (pandamium:temp sign_font.line_texts) and sets
# <sign_font.all_same> to 1 only when every line is exactly identical (text, styles, colours, font).
# Equality is detected via `data modify ... set from`: it returns success 0 when the data is unchanged,
# so any diff flips <sign_font.all_same> to 0 (same pattern as use_edit_name_tag_on_entity).
scoreboard players set <sign_font.all_same> variable 1
execute unless data storage pandamium:temp sign_font.line_texts[0] run return run scoreboard players set <sign_font.all_same> variable 0
data modify storage pandamium:temp sign_font.compare set from storage pandamium:temp sign_font.line_texts[0]
execute if data storage pandamium:temp sign_font.line_texts[1] store success score <sign_font.diff> variable run data modify storage pandamium:temp sign_font.compare set from storage pandamium:temp sign_font.line_texts[1]
execute if score <sign_font.diff> variable matches 1 run scoreboard players set <sign_font.all_same> variable 0
execute if data storage pandamium:temp sign_font.line_texts[2] store success score <sign_font.diff> variable run data modify storage pandamium:temp sign_font.compare set from storage pandamium:temp sign_font.line_texts[2]
execute if score <sign_font.diff> variable matches 1 run scoreboard players set <sign_font.all_same> variable 0
execute if data storage pandamium:temp sign_font.line_texts[3] store success score <sign_font.diff> variable run data modify storage pandamium:temp sign_font.compare set from storage pandamium:temp sign_font.line_texts[3]
execute if score <sign_font.diff> variable matches 1 run scoreboard players set <sign_font.all_same> variable 0
data remove storage pandamium:temp sign_font.compare
