# Opens the message editor dialog v2 for the draft in this click event.
# data.type: "set_message_v2"
# data.mode: "title", "message" or "full"
# data.mail_id: the mail to edit
# Dialog flow: loads mail, stores mode, opens message editor
scoreboard players set @s font.dialog_active 1
scoreboard players set @s font.dialog_mode 0
scoreboard players set @s font.dialog_grad_pick 0
scoreboard players reset @s font.gradient.left_colour
execute store result score <mail_id> variable run data get storage pandamium.db.click_events:io selected.entry.data.mail_id
scoreboard players operation @s mail_data.message_editor_mail_id = <mail_id> variable
scoreboard players set @s mail_data.message_editor_mode 0
execute if data storage pandamium.db.click_events:io selected.entry.data{mode:"title"} run scoreboard players set @s mail_data.message_editor_mode 1
execute if data storage pandamium.db.click_events:io selected.entry.data{mode:"message"} run scoreboard players set @s mail_data.message_editor_mode 2
execute store result storage pandamium:templates macro.mail_id.mail_id int 1 run scoreboard players get <mail_id> variable
function pandamium:utils/database/mail/load/from_mail_id with storage pandamium:templates macro.mail_id
execute unless data storage pandamium.db.mail:io selected run return fail
function pandamium:triggers/mail/dialog/build_message_editor_v2
