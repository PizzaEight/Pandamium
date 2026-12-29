# Opens the message-and-title editor dialog for the draft in this click event.
execute store result score <mail_id> variable run data get storage pandamium.db.click_events:io selected.entry.data.mail_id
execute store result storage pandamium:templates macro.mail_id.mail_id int 1 run scoreboard players get <mail_id> variable
function pandamium:utils/database/mail/load/from_mail_id with storage pandamium:templates macro.mail_id
execute unless data storage pandamium.db.mail:io selected run return fail
function pandamium:triggers/mail/dialog/build_message_editor
