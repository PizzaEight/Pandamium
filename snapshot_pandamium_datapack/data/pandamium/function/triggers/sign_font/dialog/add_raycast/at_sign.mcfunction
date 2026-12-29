# context: positioned at the targeted sign, as the source player; appends the typed text as a new line group (15 char budget).
scoreboard players set <segment.ok> variable 0
scoreboard players set <sign_dialog.front> variable 1
execute if block ~ ~ ~ #pandamium:all_wall_signs store result score <sign_dialog.front> variable run function pandamium:triggers/sign_font/get_facing_signs_side
execute if block ~ ~ ~ #pandamium:rotation_signs store result score <sign_dialog.front> variable run function pandamium:triggers/sign_font/get_rotation_signs_side
data remove storage pandamium:temp sign_add.messages
execute if score <sign_dialog.front> variable matches 1 run data modify storage pandamium:temp sign_add.messages set from block ~ ~ ~ front_text.messages
execute if score <sign_dialog.front> variable matches 0 run data modify storage pandamium:temp sign_add.messages set from block ~ ~ ~ back_text.messages
scoreboard players operation <segment.idx> variable = @s sign_font.field
scoreboard players remove <segment.idx> variable 1
execute store result storage pandamium:temp sign_add.idx int 1 run scoreboard players get <segment.idx> variable
function pandamium:triggers/sign_font/dialog/add_raycast/sum_line with storage pandamium:temp sign_add
data modify storage pandamium:temp font_segment.str set from storage pandamium:temp sign_add.text.text
function pandamium:impl/font/segment/str_len
execute if score <segment.len> variable matches ..-1 run scoreboard players set <segment.len> variable 0
scoreboard players operation <segment.used> variable += <segment.len> variable
scoreboard players set <segment.budget> variable 15
scoreboard players operation <segment.budget> variable -= <segment.used> variable
execute if score <segment.budget> variable matches ..0 run return 0
function pandamium:triggers/sign_font/dialog/add_raycast/append_line with storage pandamium:temp sign_add
# Repair pass: flatten every slot so untouched lines that still hold old nested lists are fixed too, not just the edited one.
function pandamium:impl/font/segment/export {ns:"pandamium:temp",path:"sign_add.messages[0]"}
data modify storage pandamium:temp sign_add.messages[0] set from storage pandamium:temp font_export
function pandamium:impl/font/segment/export {ns:"pandamium:temp",path:"sign_add.messages[1]"}
data modify storage pandamium:temp sign_add.messages[1] set from storage pandamium:temp font_export
function pandamium:impl/font/segment/export {ns:"pandamium:temp",path:"sign_add.messages[2]"}
data modify storage pandamium:temp sign_add.messages[2] set from storage pandamium:temp font_export
function pandamium:impl/font/segment/export {ns:"pandamium:temp",path:"sign_add.messages[3]"}
data modify storage pandamium:temp sign_add.messages[3] set from storage pandamium:temp font_export
execute if score <sign_dialog.front> variable matches 1 run data modify block ~ ~ ~ front_text.messages set from storage pandamium:temp sign_add.messages
execute if score <sign_dialog.front> variable matches 0 run data modify block ~ ~ ~ back_text.messages set from storage pandamium:temp sign_add.messages
scoreboard players set <segment.ok> variable 1