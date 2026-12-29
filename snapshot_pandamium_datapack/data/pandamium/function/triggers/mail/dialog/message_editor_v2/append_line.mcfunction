# Appends a typed text segment to a mail title or message component.
# Arguments: field (title/message), text
$execute if data storage pandamium.db.mail:io selected.entry.data.$(field){extra:[]} run data remove storage pandamium.db.mail:io selected.entry.data.$(field).extra
$data modify storage pandamium:temp mail_editor_line set value {text:"$(text)"}
execute if data storage pandamium:temp mail_editor_line{text:""} run return 0
data remove storage pandamium:temp mail_editor_old
$execute if data storage pandamium.db.mail:io selected.entry.data.$(field) unless data storage pandamium.db.mail:io selected.entry.data.$(field).extra run data modify storage pandamium:temp mail_editor_old set from storage pandamium.db.mail:io selected.entry.data.$(field)
$execute unless data storage pandamium.db.mail:io selected.entry.data.$(field) run data modify storage pandamium.db.mail:io selected.entry.data.$(field) set value {text:"",extra:[]}
$execute if data storage pandamium:temp mail_editor_old run data modify storage pandamium.db.mail:io selected.entry.data.$(field) set value {text:"",extra:[]}
$execute if data storage pandamium:temp mail_editor_old run data modify storage pandamium.db.mail:io selected.entry.data.$(field).extra append from storage pandamium:temp mail_editor_old
$execute if data storage pandamium.db.mail:io selected.entry.data.$(field).extra[0] if data storage pandamium:temp {mail_editor_sep:"\n"} run data modify storage pandamium.db.mail:io selected.entry.data.$(field).extra append from storage pandamium:temp mail_editor_sep
$data modify storage pandamium.db.mail:io selected.entry.data.$(field).extra append from storage pandamium:temp mail_editor_line
data remove storage pandamium:temp mail_editor_line
data remove storage pandamium:temp mail_editor_old
