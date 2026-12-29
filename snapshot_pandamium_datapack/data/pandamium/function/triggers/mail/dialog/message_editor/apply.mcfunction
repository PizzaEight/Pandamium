# Applies the editor dialog: two plain textboxes arrive as macros $(title) and $(text).
# Needs <mail_id> variable set and the mail loaded into mail:io selected.
data modify storage pandamium.db.mail:io selected.entry.data.title set value {text:""}
$data modify storage pandamium.db.mail:io selected.entry.data.title.text set value "$(title)"
execute if data storage pandamium.db.mail:io selected.entry.data.title{text:""} run data remove storage pandamium.db.mail:io selected.entry.data.title
data modify storage pandamium.db.mail:io selected.entry.data.message set value {text:""}
$data modify storage pandamium.db.mail:io selected.entry.data.message.text set value "$(text)"
execute if data storage pandamium.db.mail:io selected.entry.data.message{text:""} run data remove storage pandamium.db.mail:io selected.entry.data.message
function pandamium:utils/database/mail/save
data remove storage pandamium:temp editor_text
data remove storage pandamium:temp title_text
data remove storage pandamium:temp message_text
data remove storage pandamium:temp nl_char
# reopen the prepare dialog
function pandamium:triggers/mail/dialog/build_prepare/reopen
