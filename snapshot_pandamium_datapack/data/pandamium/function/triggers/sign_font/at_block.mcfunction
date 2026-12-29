# context: executing as the source player at the sign (from as_raycast); edits the selected line from
# the score-encoded style, writes it back, then refreshes the dialog preview from the block text.
execute if predicate pandamium:in_spawn unless predicate pandamium:player/min_staff_perms/moderator if score @s font.dialog_active matches 1 run return run function pandamium:triggers/font_dialog/sign_warning {text:"You cannot edit signs at spawn!"}
execute if predicate pandamium:in_spawn unless predicate pandamium:player/min_staff_perms/moderator run return run tellraw @s [{text:"[Sign Font]",color:"dark_red"},{text:" You cannot edit signs at spawn!",color:"red"}]
# Do Edit
scoreboard players operation <line> variable = @s sign_font
scoreboard players operation <line> variable *= #-1 constant
scoreboard players operation <line> variable /= #1000 constant
execute store success score <all_lines> variable if score <line> variable matches 5
execute unless score <line> variable matches 1..5 if score @s font.dialog_active matches 1 run return run function pandamium:triggers/font_dialog/sign_warning {text:"That is not a valid option!"}
execute unless score <line> variable matches 1..5 run return run tellraw @s [{text:"[Sign Font]",color:"dark_red"},{text:" That is not a valid option!",color:"red"}]
scoreboard players operation <style> variable = @s sign_font
scoreboard players operation <style> variable *= #-1 constant
scoreboard players operation <style> variable %= #1000 constant
execute if block ~ ~ ~ #pandamium:all_wall_signs store result score <looking_at_front> variable run function pandamium:triggers/sign_font/get_facing_signs_side
execute if block ~ ~ ~ #pandamium:rotation_signs store result score <looking_at_front> variable run function pandamium:triggers/sign_font/get_rotation_signs_side
scoreboard players set <valid_option> variable 0
scoreboard players set <returned> variable 0
function pandamium:triggers/sign_font/edit_text
# Impl warning (e.g. string too short|long) already replaced the dialog with a notice: stop here so a
# later fallback cannot replace that notice with a second dialog.
execute if score @s font.dialog_active matches 1 if score <returned> variable matches 1 run return 0
# All Lines mode flows through the same feedback + dialog rebuild as a single line (edit_text already
# applied the style to every line and wrote the block back itself).
execute if score <valid_option> variable matches 0 if score @s font.dialog_active matches 1 run return run function pandamium:triggers/font_dialog/sign_warning {text:"That is not a valid option!"}
execute if score <valid_option> variable matches 0 run return run tellraw @s [{text:"[Sign Font]",color:"dark_red"},{text:" That is not a valid option!",color:"red"}]
# In-dialog and nothing changed: stay silent (no notice dialog, and no chat message either).
execute if score <lines_changed> variable matches 0 if score @s font.dialog_active matches 1 run return 0
execute if score <lines_changed> variable matches 0 run return run tellraw @s [{text:"[Sign Font]",color:"dark_red"},{text:" Nothing changed!",color:"red"}]
# success: sound + edit particles play on both surfaces; the chat message is chat-menu only, and
# while the dialog is open the rebuild below is the confirmation.
execute if score <valid_option> variable matches 1 if score <lines_changed> variable matches 1.. run function pandamium:triggers/sign_font/dialog/change_feedback
execute unless score @s font.dialog_active matches 1 if score <valid_option> variable matches 1 if score <lines_changed> variable matches 1.. run tellraw @s [{text:"",color:"green"},{text:"[Sign Font]",color:"dark_green"}," Updated the text on the sign you are looking at!"]
# Refresh the dialog preview from the freshly written sign text so the Current Text row and the next
# colour/style edit see the styled line (mirrors the item_font preview update); then rebuild the dialog.
execute if score @s font.dialog_active matches 1 if score <valid_option> variable matches 1 if score <lines_changed> variable matches 1.. run data modify storage pandamium:temp sign_refresh set value {field:0,front:1}
execute if score @s font.dialog_active matches 1 if score <valid_option> variable matches 1 if score <lines_changed> variable matches 1.. run execute store result storage pandamium:temp sign_refresh.field int 1 run scoreboard players get @s sign_font.field
execute if score @s font.dialog_active matches 1 if score <valid_option> variable matches 1 if score <lines_changed> variable matches 1.. run execute store result storage pandamium:temp sign_refresh.front int 1 run scoreboard players get <looking_at_front> variable
execute if score @s font.dialog_active matches 1 if score <valid_option> variable matches 1 if score <lines_changed> variable matches 1.. run function pandamium:triggers/sign_font/dialog/refresh_preview with storage pandamium:temp sign_refresh
execute if score @s font.dialog_active matches 1 if score <valid_option> variable matches 1 if score <lines_changed> variable matches 1.. run function pandamium:triggers/sign_font/dialog/build
