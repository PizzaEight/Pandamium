# Appends one attached item name on its own line.
$execute unless data storage pandamium.db.mail:io selected.entry.data.items[$(index)] run return fail
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append value {text:"\n• ",color:"gray"}
$data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append from storage pandamium.db.mail:io selected.entry.data.items[$(index)].name
scoreboard players add <dialog_attachment_index> variable 1
execute store result storage pandamium:templates macro.mail_attachment.index int 1 run scoreboard players get <dialog_attachment_index> variable
function pandamium:triggers/mail/dialog/build_draft/attachments/loop with storage pandamium:templates macro.mail_attachment
