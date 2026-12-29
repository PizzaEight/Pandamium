# Selects a receiver from the dialog compose menu. Dialog mail uses the text editor for
# title/message content, keeps non-book attachments, and retains receiver validation.
# data.type: "set_receiver_v2" (player id in data.id), "set_receiver_staff_v2", "set_receiver_news_feed_v2".
# Dialog news posts use the text editor directly; chat continues through create_mail/main.
scoreboard players set @s font.dialog_active 1
execute if data storage pandamium.db.click_events:io selected.entry.data{type:"set_receiver_news_feed_v2"} run return run function pandamium:triggers/mail/dialog/create_news_post
# Offline-player search results carry username + search instead of id: resolve id first
execute if data storage pandamium.db.click_events:io selected.entry.data{type:"set_receiver_v2"} if data storage pandamium.db.click_events:io selected.entry.data.username run return run function pandamium:triggers/mail/dialog/build_search_v2/result_pick with storage pandamium.db.click_events:io selected.entry.data
execute if data storage pandamium.db.click_events:io selected.entry.data{type:"set_receiver_v2"} store result score @s mail run data get storage pandamium.db.click_events:io selected.entry.data.id
execute if data storage pandamium.db.click_events:io selected.entry.data{type:"set_receiver_staff_v2"} run scoreboard players set @s mail 1000201
execute if data storage pandamium.db.click_events:io selected.entry.data{type:"set_receiver_news_feed_v2"} run scoreboard players set @s mail 1000202
return run function pandamium:triggers/mail/create_mail/main
