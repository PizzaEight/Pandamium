# Apply item-font style/color controls to the last segment of the selected mail field.
scoreboard players operation <mail_id> variable = @s mail_data.message_editor_mail_id
execute store result storage pandamium:templates macro.mail_id.mail_id int 1 run scoreboard players get <mail_id> variable
function pandamium:utils/database/mail/load/from_mail_id with storage pandamium:templates macro.mail_id
execute unless data storage pandamium.db.mail:io selected.entry run return fail
function pandamium:triggers/mail/dialog/build_message_editor_v2/prepare_target
execute unless data storage pandamium:temp mail_editor_target if score @s mail_data.message_editor_mode matches 1 run return run dialog show @s {type:"minecraft:notice",title:"Set Mail Title",body:{type:"minecraft:plain_message",contents:"That line is empty! Type some text before applying a style or color.",width:400},action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger mail set -23"}}}
execute unless data storage pandamium:temp mail_editor_target if score @s mail_data.message_editor_mode matches 2 run return run dialog show @s {type:"minecraft:notice",title:"Set Mail Message",body:{type:"minecraft:plain_message",contents:"That line is empty! Type some text before applying a style or color.",width:400},action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger mail set -23"}}}
execute unless data storage pandamium:temp mail_editor_target run return run dialog show @s {type:"minecraft:notice",title:"Mail Message Editor",body:{type:"minecraft:plain_message",contents:"That line is empty! Type some text before applying a style or color.",width:400},action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger mail set -23"}}}

# Shared styles, fonts, rainbow, and clear-colours action.
execute if score @s mail matches -1032..-1001 run scoreboard players set <style> variable -1000
execute if score @s mail matches -1032..-1001 run scoreboard players operation <style> variable -= @s mail
execute if score @s mail matches -1032..-1001 run data modify storage pandamium:temp text set from storage pandamium:temp mail_editor_target
execute if score @s mail matches -1032..-1001 run function pandamium:impl/font/apply_style/main
execute if score @s mail matches -1032..-1001 if score <valid_option> variable matches 1 run data modify storage pandamium:temp mail_editor_target set from storage pandamium:temp text
execute if score @s mail matches -9005 run scoreboard players set <style> variable 34
execute if score @s mail matches -9005 run data modify storage pandamium:temp text set from storage pandamium:temp mail_editor_target
execute if score @s mail matches -9005 run function pandamium:impl/font/apply_style/main
execute if score @s mail matches -9005 if score <valid_option> variable matches 1 run data modify storage pandamium:temp mail_editor_target set from storage pandamium:temp text

# A gradient start colour is staged until the second colour is chosen.
execute if score @s mail matches -199..-101 if score @s font.dialog_mode matches 1 if score @s font.dialog_grad_pick matches 0 run scoreboard players set <colour> variable -100
execute if score @s mail matches -199..-101 if score @s font.dialog_mode matches 1 if score @s font.dialog_grad_pick matches 0 run scoreboard players operation <colour> variable -= @s mail
execute if score @s mail matches -199..-101 if score @s font.dialog_mode matches 1 if score @s font.dialog_grad_pick matches 0 run function pandamium:impl/font/get_colour
execute if score @s mail matches -199..-101 if score @s font.dialog_mode matches 1 if score @s font.dialog_grad_pick matches 0 store result score @s font.gradient.left_colour run data get storage pandamium:temp colour.int
execute if score @s mail matches -199..-101 if score @s font.dialog_mode matches 1 if score @s font.dialog_grad_pick matches 0 run scoreboard players set @s font.dialog_grad_pick 1
execute if score @s mail matches -199..-101 if score @s font.dialog_mode matches 1 if score @s font.dialog_grad_pick matches 1 run return run function pandamium:triggers/mail/dialog/build_message_editor_v2
execute if score @s mail matches -199..-101 if score @s font.dialog_mode matches 1 if score @s font.dialog_grad_pick matches 1 run scoreboard players set <colour> variable -200
execute if score @s mail matches -199..-101 if score @s font.dialog_mode matches 1 if score @s font.dialog_grad_pick matches 1 run scoreboard players operation <colour> variable -= @s mail
execute if score @s mail matches -199..-101 if score @s font.dialog_mode matches 1 if score @s font.dialog_grad_pick matches 1 run function pandamium:impl/font/get_colour
execute if score @s mail matches -199..-101 if score @s font.dialog_mode matches 1 if score @s font.dialog_grad_pick matches 1 run data modify storage pandamium:text result set from storage pandamium:temp mail_editor_target
execute if score @s mail matches -199..-101 if score @s font.dialog_mode matches 1 if score @s font.dialog_grad_pick matches 1 run scoreboard players set <returned> variable 0
execute if score @s mail matches -199..-101 if score @s font.dialog_mode matches 1 if score @s font.dialog_grad_pick matches 1 run function pandamium:impl/font/apply_style/gradient_colour
execute if score @s mail matches -199..-101 if score @s font.dialog_mode matches 1 if score @s font.dialog_grad_pick matches 1 if score <returned> variable matches 1 run return 0
execute if score @s mail matches -199..-101 if score @s font.dialog_mode matches 1 if score @s font.dialog_grad_pick matches 1 run data modify storage pandamium:temp mail_editor_target set from storage pandamium:text result
execute if score @s mail matches -199..-101 if score @s font.dialog_mode matches 1 if score @s font.dialog_grad_pick matches 1 run scoreboard players reset @s font.gradient.left_colour
execute if score @s mail matches -199..-101 if score @s font.dialog_mode matches 1 if score @s font.dialog_grad_pick matches 1 run scoreboard players set @s font.dialog_grad_pick 0

# Solid palette colour.
execute if score @s mail matches -199..-101 if score @s font.dialog_mode matches 0 run scoreboard players set <colour> variable -100
execute if score @s mail matches -199..-101 if score @s font.dialog_mode matches 0 run scoreboard players operation <colour> variable -= @s mail
execute if score @s mail matches -199..-101 if score @s font.dialog_mode matches 0 run function pandamium:impl/font/get_colour
execute if score @s mail matches -199..-101 if score @s font.dialog_mode matches 0 run data modify storage pandamium:text result set from storage pandamium:temp mail_editor_target
execute if score @s mail matches -199..-101 if score @s font.dialog_mode matches 0 run function pandamium:impl/font/apply_style/solid_color
execute if score @s mail matches -199..-101 if score @s font.dialog_mode matches 0 run data modify storage pandamium:temp mail_editor_target set from storage pandamium:text result

# Gradient end colour.
execute if score @s mail matches -299..-201 if score @s font.dialog_mode matches 1 run scoreboard players set <colour> variable -200
execute if score @s mail matches -299..-201 if score @s font.dialog_mode matches 1 run scoreboard players operation <colour> variable -= @s mail
execute if score @s mail matches -299..-201 if score @s font.dialog_mode matches 1 run function pandamium:impl/font/get_colour
execute if score @s mail matches -299..-201 if score @s font.dialog_mode matches 1 run data modify storage pandamium:text result set from storage pandamium:temp mail_editor_target
execute if score @s mail matches -299..-201 if score @s font.dialog_mode matches 1 run scoreboard players set <returned> variable 0
execute if score @s mail matches -299..-201 if score @s font.dialog_mode matches 1 run function pandamium:impl/font/apply_style/gradient_colour
execute if score @s mail matches -299..-201 if score @s font.dialog_mode matches 1 if score <returned> variable matches 1 run return 0
execute if score @s mail matches -299..-201 if score @s font.dialog_mode matches 1 run data modify storage pandamium:temp mail_editor_target set from storage pandamium:text result
execute if score @s mail matches -299..-201 if score @s font.dialog_mode matches 1 run scoreboard players reset @s font.gradient.left_colour
execute if score @s mail matches -299..-201 if score @s font.dialog_mode matches 1 run scoreboard players set @s font.dialog_grad_pick 0

# Copy the edited segment back into the stored title/message and reopen the editor.
execute if score <mail_editor_target_is_extra> variable matches 1 if score @s mail_data.message_editor_field matches 0 run data modify storage pandamium.db.mail:io selected.entry.data.title.extra[-1] set from storage pandamium:temp mail_editor_target
execute if score <mail_editor_target_is_extra> variable matches 1 if score @s mail_data.message_editor_field matches 1 run data modify storage pandamium.db.mail:io selected.entry.data.message.extra[-1] set from storage pandamium:temp mail_editor_target
execute unless score <mail_editor_target_is_extra> variable matches 1 if score @s mail_data.message_editor_field matches 0 run data modify storage pandamium.db.mail:io selected.entry.data.title set from storage pandamium:temp mail_editor_target
execute unless score <mail_editor_target_is_extra> variable matches 1 if score @s mail_data.message_editor_field matches 1 run data modify storage pandamium.db.mail:io selected.entry.data.message set from storage pandamium:temp mail_editor_target
function pandamium:utils/database/mail/save
function pandamium:triggers/mail/dialog/build_message_editor_v2
