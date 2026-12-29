scoreboard players operation <mail_id> variable = @s mail_data.message_editor_mail_id
execute store result storage pandamium:templates macro.mail_id.mail_id int 1 run scoreboard players get <mail_id> variable
function pandamium:utils/database/mail/load/from_mail_id with storage pandamium:templates macro.mail_id
execute unless data storage pandamium.db.mail:io selected.entry run return fail
execute if score @s mail_data.message_editor_field matches 0 run data remove storage pandamium.db.mail:io selected.entry.data.title
execute if score @s mail_data.message_editor_field matches 1 run data remove storage pandamium.db.mail:io selected.entry.data.message
function pandamium:utils/database/mail/save
function pandamium:triggers/mail/dialog/build_message_editor_v2
