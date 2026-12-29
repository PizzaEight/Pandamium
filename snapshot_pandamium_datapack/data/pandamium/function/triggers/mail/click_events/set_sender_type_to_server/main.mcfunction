# load mail
execute store result score <mail_id> variable store result storage pandamium:templates macro.mail_id.mail_id int 1 run data get storage pandamium.db.click_events:io selected.entry.data.mail_id
function pandamium:utils/database/mail/load/from_mail_id with storage pandamium:templates macro.mail_id
data modify storage pandamium.db.mail:io selected.entry.sender.type set value "server"
execute store result storage pandamium:templates macro.id.id int 1 run scoreboard players get @s id
function pandamium:triggers/mail/expire_mail_click_events with storage pandamium:templates macro.id
execute if score @s font.dialog_active matches 1 run function pandamium:triggers/mail/dialog/build_prepare_v2
execute unless score @s font.dialog_active matches 1 run function pandamium:triggers/mail/print_preparation_menu
function pandamium:utils/database/mail/save
