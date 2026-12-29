# Rich mail text editor. The mail ID and editor mode are stored per player so native dialog
# actions can rebuild the editor without depending on the shared function-local storage.
scoreboard players set @s font.dialog_active 1
execute unless score @s mail_data.message_editor_mail_id matches 1.. run return fail
scoreboard players operation <mail_id> variable = @s mail_data.message_editor_mail_id
execute store result storage pandamium:templates macro.mail_id.mail_id int 1 run scoreboard players get <mail_id> variable
function pandamium:utils/database/mail/load/from_mail_id with storage pandamium:templates macro.mail_id
execute unless data storage pandamium.db.mail:io selected.entry run return fail
execute if data storage pandamium.db.mail:io selected.entry.data.title{extra:[]} run data remove storage pandamium.db.mail:io selected.entry.data.title.extra
execute if data storage pandamium.db.mail:io selected.entry.data.message{extra:[]} run data remove storage pandamium.db.mail:io selected.entry.data.message.extra
execute unless score @s mail_data.message_editor_mode matches 0..2 run scoreboard players set @s mail_data.message_editor_mode 0
execute unless score @s mail_data.message_editor_field matches 0..1 run scoreboard players set @s mail_data.message_editor_field 0
execute unless score @s font.dialog_mode matches 0..1 run scoreboard players set @s font.dialog_mode 0
execute unless score @s font.dialog_grad_pick matches 0..1 run scoreboard players set @s font.dialog_grad_pick 0
execute unless score @s font.color_target matches 0..1 run scoreboard players set @s font.color_target 0
scoreboard players set @s font.dialog_source 3
execute if score @s mail_data.message_editor_mode matches 1 run scoreboard players set @s mail_data.message_editor_field 0
execute if score @s mail_data.message_editor_mode matches 1 run function pandamium:triggers/mail/dialog/build_message_editor_v2/title_mode
execute if score @s mail_data.message_editor_mode matches 2 run scoreboard players set @s mail_data.message_editor_field 1
execute if score @s mail_data.message_editor_mode matches 2 run function pandamium:triggers/mail/dialog/build_message_editor_v2/message_mode
execute if score @s mail_data.message_editor_mode matches 0 run function pandamium:triggers/mail/dialog/build_message_editor_v2/full_mode
function pandamium:utils/show_dialog with storage pandamium:local functions."pandamium:triggers/mail/*"
