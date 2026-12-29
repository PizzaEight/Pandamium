# Send Mail dialog v2 — mirrors triggers/mail/print_selection_menu (chat) in dialog format.
# Shows online players, Search Offline Players, Other Mailboxes.
# Picking a player creates a draft and opens the prepare dialog.
# Arguments: none
say [COMPOSE-V2] start
scoreboard players set @s font.dialog_active 1
scoreboard players reset @s mail
# Rate limit check
execute if function pandamium:triggers/mail/check_if_mail_limited run return 0
say [COMPOSE-V2] passed rate limit
# Expire old click events
execute store result storage pandamium:templates macro.id.id int 1 run scoreboard players get @s id
function pandamium:triggers/mail/expire_mail_click_events with storage pandamium:templates macro.id
# Store source player id for self-check
scoreboard players operation <source_id> variable = @s id
# Stage dialog
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog set value {type:"minecraft:notice",title:"Send Mail",external_title:"Send Mail",body:[{type:"minecraft:plain_message",contents:[{text:"Players:",color:"white",bold:true}],width:400}],pause:false,after_action:"none",action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger mail set -13"}},columns:2}
# Build online player list
say [COMPOSE-V2] staged dialog; before player list
function pandamium:utils/run_command_as_players_sorted_by_rank {command:"function pandamium:triggers/mail/dialog/build_compose_v2/as_player"}
say [COMPOSE-V2] after player list
# Search Offline Players row
function pandamium:utils/database/click_events/load_new
function pandamium:utils/database/click_events/modify/set_owner/from_self
function pandamium:utils/database/click_events/modify/set_trigger {trigger:"mail"}
data modify storage pandamium.db.click_events:io selected.entry.data.type set value "search_players_v2"
data modify storage pandamium.db.click_events:io selected.entry.data.search set value ""
say [COMPOSE-V2] pre-save search
function pandamium:utils/database/click_events/save
say [COMPOSE-V2] post-save search
data modify storage pandamium:temp search_button set value {text:"[Search Offline Players]",color:"#6100B9",hover_event:{action:"show_text",value:{text:"Click to search for players by username",color:"#6100B9"}},click_event:{}}
data modify storage pandamium:temp search_button.click_event set from storage pandamium.db.click_events:io selected.entry.click_event_root.click_event
say [COMPOSE-V2] search button click_event copied
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:" ",color:"white"}],width:400}
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append from storage pandamium:temp search_button
say [COMPOSE-V2] after search button
# Other Mailboxes section
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:"Other Mailboxes:",color:"aqua",bold:true}],width:400}
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append value {text:" ",color:"white"}
# Mail the Staff Team
execute unless predicate pandamium:player/min_staff_perms/helper run function pandamium:utils/database/click_events/load_new
execute unless predicate pandamium:player/min_staff_perms/helper run function pandamium:utils/database/click_events/modify/set_owner/from_self
execute unless predicate pandamium:player/min_staff_perms/helper run function pandamium:utils/database/click_events/modify/set_trigger {trigger:"mail"}
execute unless predicate pandamium:player/min_staff_perms/helper run data modify storage pandamium.db.click_events:io selected.entry.data.type set value "set_receiver_staff_v2"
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
execute if predicate pandamium:player/min_staff_perms/admin run data modify storage pandamium.db.click_events:io selected.entry.data.type set value "set_receiver_news_feed_v2"
execute if predicate pandamium:player/min_staff_perms/admin run execute store result storage pandamium.db.click_events:io selected.entry.data.mail_id int 1 run scoreboard players get @s id
execute if predicate pandamium:player/min_staff_perms/admin run data modify storage pandamium:temp news_button set value {text:"[Create a News Post]",color:"#00AA7F",hover_event:{action:"show_text",value:[{text:"Click to send mail to\n",color:"#00AA7F"},{text:"News Feed",bold:true}]},click_event:{}}
execute if predicate pandamium:player/min_staff_perms/admin run data modify storage pandamium:temp news_button.click_event set from storage pandamium.db.click_events:io selected.entry.click_event_root.click_event
execute if predicate pandamium:player/min_staff_perms/admin run function pandamium:utils/database/click_events/save
execute if predicate pandamium:player/min_staff_perms/admin run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append from storage pandamium:temp news_button
say [COMPOSE-V2] calling show_dialog now
function pandamium:utils/show_dialog with storage pandamium:local functions."pandamium:triggers/mail/*"
say [COMPOSE-V2] show_dialog returned