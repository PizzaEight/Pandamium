scoreboard players set @s mail_data.message_editor_field 1
scoreboard players operation <mail_id> variable = @s mail_data.message_editor_mail_id
data remove storage pandamium:temp mail_editor_removed
execute store result storage pandamium:templates macro.mail_id.mail_id int 1 run scoreboard players get <mail_id> variable
function pandamium:utils/database/mail/load/from_mail_id with storage pandamium:templates macro.mail_id
execute unless data storage pandamium.db.mail:io selected.entry run return fail
execute unless data storage pandamium.db.mail:io selected.entry.data.message.extra[-1] run data remove storage pandamium.db.mail:io selected.entry.data.message
execute if data storage pandamium.db.mail:io selected.entry.data.message.extra[-1] run data modify storage pandamium:temp mail_editor_removed set from storage pandamium.db.mail:io selected.entry.data.message.extra[-1]
execute if data storage pandamium.db.mail:io selected.entry.data.message.extra[-1] run data remove storage pandamium.db.mail:io selected.entry.data.message.extra[-1]
execute if data storage pandamium:temp {mail_editor_removed:"\n"} run data remove storage pandamium.db.mail:io selected.entry.data.message.extra[-1]
data remove storage pandamium:temp mail_editor_removed
execute if data storage pandamium.db.mail:io selected.entry.data.message.extra[-1] run data modify storage pandamium:temp mail_editor_removed set from storage pandamium.db.mail:io selected.entry.data.message.extra[-1]
execute if data storage pandamium:temp {mail_editor_removed:"\n"} run data remove storage pandamium.db.mail:io selected.entry.data.message.extra[-1]
data remove storage pandamium:temp mail_editor_removed
execute if data storage pandamium.db.mail:io selected.entry.data.message{text:""} unless data storage pandamium.db.mail:io selected.entry.data.message.extra[0] run data remove storage pandamium.db.mail:io selected.entry.data.message
function pandamium:utils/database/mail/save
function pandamium:triggers/mail/dialog/build_message_editor_v2
