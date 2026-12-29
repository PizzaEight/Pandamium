# Sends the composed mail. Requires temp.mail_compose_receiver_id (receiver selected via Search
# Players or Reply). Reads $(message) from the dialog input.
execute unless data storage pandamium:temp mail_compose_receiver_id run return run tellraw @s [{text:"[Mail]",color:"dark_red"},{text:" Select a receiver first (use Search Players).",color:"red"}]
execute store result score <receiver_id> variable run data get storage pandamium:temp mail_compose_receiver_id
execute if score <receiver_id> variable = @s id run return run tellraw @s [{text:"[Mail]",color:"dark_red"},{text:" You cannot send yourself mail!",color:"red"}]
execute if function pandamium:triggers/mail/check_if_mail_limited run return 0
# create the mail entry
execute store result score <mail_id> variable run function pandamium:utils/database/mail/load_new
execute store result storage pandamium:templates macro.id.id int 1 run scoreboard players get @s id
function pandamium:utils/database/mail/modify/add_sender_from_id with storage pandamium:templates macro.id
execute store result storage pandamium:templates macro.id.id int 1 run scoreboard players get <receiver_id> variable
function pandamium:utils/database/mail/modify/add_receiver_from_id with storage pandamium:templates macro.id
# set the message from the dialog input
$data modify storage pandamium.db.mail:io selected.entry.data.message set value {text:"$(message)"}
# send and save
function pandamium:utils/database/mail/modify/send
function pandamium:utils/database/mail/save
# clear receiver state and confirm
data remove storage pandamium:temp mail_compose_receiver_id
function pandamium:triggers/mail/dialog/build_compose_sent
