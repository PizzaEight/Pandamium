# Send Mail dialog — mirrors triggers/mail/print_selection_menu (chat): a list of online
# players to mail, a link to the offline-player search, and "other mailboxes" targets.
# Picking a player stores a mail set_receiver click event; picking a mailbox opens the
# prepare dialog straight away (receiver preselected).
scoreboard players set @s font.dialog_active 1
scoreboard players reset @s mail
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog set value {type:"minecraft:notice",title:"Send Mail",external_title:"Send Mail",body:[{type:"minecraft:plain_message",contents:[{text:"Players:",color:"white",bold:true}],width:400}],pause:false,after_action:"none",action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger mail set -49"}},columns:2}
execute store result storage pandamium:templates macro.id.id int 1 run scoreboard players get @s id
function pandamium:triggers/mail/expire_mail_click_events with storage pandamium:templates macro.id
scoreboard players operation <source_id> variable = @s id
function pandamium:utils/run_command_as_players_sorted_by_rank {command:"function pandamium:triggers/mail/dialog/build_compose/as_player"}
# search offline players row
execute if score @s mail_data.drafts matches 0.. run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:" ",color:"white"},{text:"[Search Offline Players]",color:"#6100B9",hover_event:{action:"show_text",value:{text:"Click to search for players by username",color:"#6100B9"}},click_event:{action:"run_command",command:"trigger mail set -8"}}],width:400}
# other mailboxes
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:"Other Mailboxes:",color:"aqua",bold:true}],width:400}
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append value {text:" ",color:"white"}
# Mail the Staff Team — for non-staff this stores a set_receiver (staff) event; staff are told to use Discord
execute unless predicate pandamium:player/min_staff_perms/helper run function pandamium:utils/database/click_events/load_new
execute unless predicate pandamium:player/min_staff_perms/helper run function pandamium:utils/database/click_events/modify/set_owner/from_self
execute unless predicate pandamium:player/min_staff_perms/helper run function pandamium:utils/database/click_events/modify/set_trigger {trigger:"mail"}
execute unless predicate pandamium:player/min_staff_perms/helper run data modify storage pandamium.db.click_events:io selected.entry.data.type set value "set_receiver_staff"
execute unless predicate pandamium:player/min_staff_perms/helper run execute store result storage pandamium.db.click_events:io selected.entry.data.mail_id int 1 run scoreboard players get @s id
execute unless predicate pandamium:player/min_staff_perms/helper run data modify storage pandamium:temp staff_button set value {text:"[Mail the Staff Team]",color:"yellow",hover_event:{action:"show_text",value:[{text:"Click to send mail to\n",color:"yellow"},{text:"The Staff Team",bold:true}]},click_event:{}}
execute unless predicate pandamium:player/min_staff_perms/helper run data modify storage pandamium:temp staff_button.click_event set from storage pandamium.db.click_events:io selected.entry.click_event_root.click_event
execute unless predicate pandamium:player/min_staff_perms/helper run function pandamium:utils/database/click_events/save
execute unless predicate pandamium:player/min_staff_perms/helper run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append from storage pandamium:temp staff_button
execute if predicate pandamium:player/min_staff_perms/helper run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append value {text:"[Mail the Staff Team]",color:"gray",hover_event:{action:"show_text",value:{text:"Use the staff channels on the Discord server",color:"gray"}}}
# Create a News Post (admins)
execute if predicate pandamium:player/min_staff_perms/admin run function pandamium:utils/database/click_events/load_new
execute if predicate pandamium:player/min_staff_perms/admin run function pandamium:utils/database/click_events/modify/set_owner/from_self
execute if predicate pandamium:player/min_staff_perms/admin run function pandamium:utils/database/click_events/modify/set_trigger {trigger:"mail"}
execute if predicate pandamium:player/min_staff_perms/admin run data modify storage pandamium.db.click_events:io selected.entry.data.type set value "set_receiver_news_feed"
execute if predicate pandamium:player/min_staff_perms/admin run execute store result storage pandamium.db.click_events:io selected.entry.data.mail_id int 1 run scoreboard players get @s id
execute if predicate pandamium:player/min_staff_perms/admin run data modify storage pandamium:temp news_button set value {text:"[Create a News Post]",color:"#00AA7F",hover_event:{action:"show_text",value:[{text:"Click to send mail to\n",color:"#00AA7F"},{text:"News Feed",bold:true}]},click_event:{}}
execute if predicate pandamium:player/min_staff_perms/admin run data modify storage pandamium:temp news_button.click_event set from storage pandamium.db.click_events:io selected.entry.click_event_root.click_event
execute if predicate pandamium:player/min_staff_perms/admin run function pandamium:utils/database/click_events/save
execute if predicate pandamium:player/min_staff_perms/admin run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append from storage pandamium:temp news_button
function pandamium:utils/show_dialog with storage pandamium:local functions."pandamium:triggers/mail/*"
