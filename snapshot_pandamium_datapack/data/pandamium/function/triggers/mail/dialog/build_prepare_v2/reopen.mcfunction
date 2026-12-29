# Reopens the prepare dialog v2 after a modification. Reloads the draft mail from <mail_id>.
data remove storage pandamium.db.mail:io selected
execute store result storage pandamium:templates macro.mail_id.mail_id int 1 run scoreboard players get <mail_id> variable
function pandamium:utils/database/mail/load/from_mail_id with storage pandamium:templates macro.mail_id
execute unless data storage pandamium.db.mail:io selected run return fail
function pandamium:triggers/mail/dialog/build_prepare_v2