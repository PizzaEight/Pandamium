# load mail
scoreboard players operation <mail_id> variable = @s mail
scoreboard players operation <mail_id> variable *= #-1 constant
execute store result storage pandamium:templates macro.mail_id.mail_id int 1 run scoreboard players remove <mail_id> variable 3000000
function pandamium:utils/database/mail/load/from_mail_id with storage pandamium:templates macro.mail_id
# check access
execute store result score <sender_id> variable run data get storage pandamium.db.mail:io selected.entry.sender.id
execute unless score <sender_id> variable = @s id if score @s font.dialog_active matches 1 run return run function pandamium:triggers/mail/dialog/show_error {message:"You are not a sender of that mail entry!",return_score:-53}
execute unless score <sender_id> variable = @s id run tellraw @s [{text:"[Mail]",color:"dark_red"},{text:" You are not a sender of that mail entry!",color:"red"}]
# open in dialog or chat
execute if score @s font.dialog_active matches 1 store result score <mail_id> variable run data get storage pandamium.db.mail:io selected.entry.mail_id
execute if score @s font.dialog_active matches 1 run return run function pandamium:triggers/mail/dialog/build_prepare_v2/reopen
# print draft (chat)
execute store result storage pandamium:templates macro.id.id int 1 run scoreboard players get @s id
function pandamium:triggers/mail/expire_mail_click_events with storage pandamium:templates macro.id
function pandamium:triggers/mail/print_preparation_menu
