# load mail
execute store result score <mail_id> variable store result storage pandamium:templates macro.mail_id.mail_id int 1 run data get storage pandamium.db.click_events:io selected.entry.data.mail_id
function pandamium:utils/database/mail/load/from_mail_id with storage pandamium:templates macro.mail_id
scoreboard players set <mail_open_return_score> variable -4000000
scoreboard players operation <mail_open_return_score> variable -= <mail_id> variable
execute if score @s font.dialog_active matches 1 store result storage pandamium:templates macro.mail_error.return_score int 1 run scoreboard players get <mail_open_return_score> variable
execute unless data storage pandamium.db.mail:io selected.entry{ephemeral:1b} if score @s font.dialog_active matches 1 run data modify storage pandamium:templates macro.mail_error.message set value "This mail is not ephemeral!"
execute unless data storage pandamium.db.mail:io selected.entry{ephemeral:1b} if score @s font.dialog_active matches 1 run return run function pandamium:triggers/mail/dialog/show_error with storage pandamium:templates macro.mail_error
execute unless data storage pandamium.db.mail:io selected.entry{ephemeral:1b} run return run tellraw @s [{text:"[Mail]",color:"dark_red"},{text:" This mail is not ephemeral!",color:"red"}]
execute store result storage pandamium:templates macro.id.id int 1 run scoreboard players get @s id
function pandamium:triggers/mail/expire_mail_click_events with storage pandamium:templates macro.id
data modify storage pandamium.db.mail:io selected.entry.data.completed_ephemeral set value 1b
function pandamium:utils/database/players/load/self
function pandamium:triggers/mail/remove_mail_from_inbox_of_selected_player with storage pandamium.db.mail:io selected.entry
function pandamium:utils/database/players/save
execute unless score @s font.dialog_active matches 1 run tellraw @s [{text:"[Mail]",color:"dark_green"},{text:" Ephemeral mail was removed from your inbox. ",color:"green",extra:[{text:"[Main Menu]",color:"gold",hover_event:{action:"show_text",value:[{text:"Click to go to ",color:"gold"},{text:"Main Menu",bold:true}," page"]},click_event:{action:"run_command",command:"trigger mail set -1"}}]}]
function pandamium:utils/database/mail/save
execute if score @s font.dialog_active matches 1 run return run function pandamium:triggers/mail/dialog/build_open_action_result {message:"Ephemeral mail was removed from your inbox."}
