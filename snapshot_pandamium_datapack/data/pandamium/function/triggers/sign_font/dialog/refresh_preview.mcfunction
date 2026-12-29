# Arguments: field, front. Refreshes sign_font.preview_text from the sign block at the executor's
# position after a dialog style/font/rainbow edit, so the Current Text row and the next edit see the
# freshly styled line (mirrors the item_font preview update in apply_style_lore).
$execute if score $(front) matches 1 if score $(field) matches 1 run data modify storage pandamium:temp sign_font.preview_text set from block ~ ~ ~ front_text.messages[0]
$execute if score $(front) matches 1 if score $(field) matches 2 run data modify storage pandamium:temp sign_font.preview_text set from block ~ ~ ~ front_text.messages[1]
$execute if score $(front) matches 1 if score $(field) matches 3 run data modify storage pandamium:temp sign_font.preview_text set from block ~ ~ ~ front_text.messages[2]
$execute if score $(front) matches 1 if score $(field) matches 4 run data modify storage pandamium:temp sign_font.preview_text set from block ~ ~ ~ front_text.messages[3]
$execute if score $(front) matches 0 if score $(field) matches 1 run data modify storage pandamium:temp sign_font.preview_text set from block ~ ~ ~ back_text.messages[0]
$execute if score $(front) matches 0 if score $(field) matches 2 run data modify storage pandamium:temp sign_font.preview_text set from block ~ ~ ~ back_text.messages[1]
$execute if score $(front) matches 0 if score $(field) matches 3 run data modify storage pandamium:temp sign_font.preview_text set from block ~ ~ ~ back_text.messages[2]
$execute if score $(front) matches 0 if score $(field) matches 4 run data modify storage pandamium:temp sign_font.preview_text set from block ~ ~ ~ back_text.messages[3]
