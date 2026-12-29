# Selects a receiver and opens the dialog prepare screen (dialog flow), or preselects the
# receiver and reprints the chat compose menu (chat flow).
# data.type: "set_receiver" (player id in data.id), "set_receiver_staff", "set_receiver_news_feed".
execute if score @s font.dialog_active matches 0 run return run function pandamium:triggers/mail/click_events/set_receiver/chat
# --- dialog flow: create a fresh unsent draft entry with this receiver ---
data remove storage pandamium.db.mail:io selected
function pandamium:utils/database/mail/load_new
# receiver
execute if data storage pandamium.db.click_events:io selected.entry.data{type:"set_receiver"} run data modify storage pandamium.db.mail:io selected.entry.receivers set value [{}]
execute if data storage pandamium.db.click_events:io selected.entry.data{type:"set_receiver"} run data modify storage pandamium.db.mail:io selected.entry.receivers[0].id set from storage pandamium.db.click_events:io selected.entry.data.id
execute if data storage pandamium.db.click_events:io selected.entry.data{type:"set_receiver_staff"} run data modify storage pandamium.db.mail:io selected.entry.receiver_type set value "staff"
execute if data storage pandamium.db.click_events:io selected.entry.data{type:"set_receiver_news_feed"} run data modify storage pandamium.db.mail:io selected.entry.receiver_type set value "news_feed"
# sender (the current player, no explicit type = player)
execute store result storage pandamium.db.mail:io selected.entry.sender.id int 1 run scoreboard players get @s id
# mark as draft
data modify storage pandamium.db.mail:io selected.entry.draft set value 1b
function pandamium:utils/database/mail/save
execute store result score <mail_id> variable run data get storage pandamium.db.mail:io selected.entry.mail_id
function pandamium:triggers/mail/dialog/build_prepare
