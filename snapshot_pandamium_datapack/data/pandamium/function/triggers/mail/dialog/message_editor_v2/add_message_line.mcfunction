# Dialog action receives title and text inputs as function macro arguments.
scoreboard players set @s mail_data.message_editor_field 1
scoreboard players operation <mail_id> variable = @s mail_data.message_editor_mail_id
execute store result storage pandamium:templates macro.mail_id.mail_id int 1 run scoreboard players get <mail_id> variable
function pandamium:utils/database/mail/load/from_mail_id with storage pandamium:templates macro.mail_id
execute unless data storage pandamium.db.mail:io selected run return fail
data modify storage pandamium:temp mail_editor_sep set value ""
$function pandamium:triggers/mail/dialog/message_editor_v2/append_line {field:"message",text:"$(text)"}
function pandamium:utils/database/mail/save
function pandamium:triggers/mail/dialog/build_message_editor_v2
