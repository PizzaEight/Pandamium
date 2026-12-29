# Prepare-to-send dialog — mirrors triggers/mail/print_preparation_menu (chat).
# Needs <mail_id> variable set; mail:io selected holds the unsent draft entry.
# Title is offered inside Modifications (via the message dialog) rather than at the top.
scoreboard players set @s font.dialog_active 1
scoreboard players reset @s mail
execute store result storage pandamium:templates macro.mail__open.id int 1 run data get storage pandamium.db.mail:io selected.entry.mail_id
# receiver display name
execute store success score <receiver_type_is_news_feed> variable if data storage pandamium.db.mail:io selected.entry{receiver_type:"news_feed"}
execute store success score <receiver_type_is_staff> variable if data storage pandamium.db.mail:io selected.entry{receiver_type:"staff"}
scoreboard players set <receiver_type_is_player> variable 0
execute unless score <receiver_type_is_news_feed> variable matches 1 unless score <receiver_type_is_staff> variable matches 1 run scoreboard players set <receiver_type_is_player> variable 1
execute if score <receiver_type_is_player> variable matches 1 store result storage pandamium:templates macro.id.id int 1 run data get storage pandamium.db.mail:io selected.entry.receivers[0].id
execute if score <receiver_type_is_player> variable matches 1 run function pandamium:utils/get/display_name/from_id with storage pandamium:templates macro.id
execute if score <receiver_type_is_player> variable matches 1 run data modify storage pandamium:temp receiver_display_name set from storage pandamium:temp display_name
execute if score <receiver_type_is_player> variable matches 1 if data storage pandamium.db.mail:io selected.entry.receivers[1] run data modify storage pandamium:temp receiver_display_name set value {text:"Multiple Players"}
execute if score <receiver_type_is_player> variable matches 0 if score <receiver_type_is_news_feed> variable matches 1 run data modify storage pandamium:temp receiver_display_name set value {text:"News Feed",color:"#00AA7F"}
execute if score <receiver_type_is_player> variable matches 0 if score <receiver_type_is_staff> variable matches 1 run data modify storage pandamium:temp receiver_display_name set value {text:"The Staff Team",color:"yellow"}
execute store success score <has_message> variable if data storage pandamium.db.mail:io selected.entry.data.message
execute store result score <attachment_slots_filled> variable run data get storage pandamium.db.mail:io selected.entry.data.items
# stage dialog
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog set value {type:"minecraft:notice",title:"Preparing to Send Mail",external_title:"Preparing to Send Mail",body:[{type:"minecraft:plain_message",contents:[{text:"To: ",color:"gray"}],width:400}],pause:false,after_action:"none",action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger mail set -49"}},columns:2}
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[0].contents append value {text:"",color:"aqua",extra:[]}
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[0].contents[-1].extra append from storage pandamium:temp receiver_display_name
# modifications
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:""},{text:"Modifications: ",color:"aqua",bold:true}],width:400}
# add/edit message (opens the message dialog)
function pandamium:utils/database/click_events/load_new
function pandamium:utils/database/click_events/modify/set_owner/from_self
function pandamium:utils/database/click_events/modify/set_trigger {trigger:"mail"}
data modify storage pandamium.db.click_events:io selected.entry.data.type set value "dialog_edit_message"
execute store result storage pandamium.db.click_events:io selected.entry.data.mail_id int 1 run scoreboard players get <mail_id> variable
execute if score <has_message> variable matches 0 run data modify storage pandamium:temp msg_button set value {text:"[Add a Message and Title]",color:"dark_aqua",hover_event:{action:"show_text",value:{text:"Click to write a message and title for your mail",color:"dark_aqua"}},click_event:{}}
execute if score <has_message> variable matches 1 run data modify storage pandamium:temp msg_button set value {text:"[Edit Message and Title]",color:"dark_aqua",hover_event:{action:"show_text",value:{text:"Click to edit your mail's message and title",color:"dark_aqua"}},click_event:{}}
data modify storage pandamium:temp msg_button.click_event set from storage pandamium.db.click_events:io selected.entry.click_event_root.click_event
function pandamium:utils/database/click_events/save
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append value {text:"\n\n",color:"gray"}
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append from storage pandamium:temp msg_button
# attach item
execute if score <receiver_type_is_news_feed> variable matches 0 if score <attachment_slots_filled> variable matches 0..4 run function pandamium:utils/database/click_events/load_new
execute if score <receiver_type_is_news_feed> variable matches 0 if score <attachment_slots_filled> variable matches 0..4 run function pandamium:utils/database/click_events/modify/set_owner/from_self
execute if score <receiver_type_is_news_feed> variable matches 0 if score <attachment_slots_filled> variable matches 0..4 run function pandamium:utils/database/click_events/modify/set_trigger {trigger:"mail"}
execute if score <receiver_type_is_news_feed> variable matches 0 if score <attachment_slots_filled> variable matches 0..4 run data modify storage pandamium.db.click_events:io selected.entry.data.type set value "add_item"
execute if score <receiver_type_is_news_feed> variable matches 0 if score <attachment_slots_filled> variable matches 0..4 run execute store result storage pandamium.db.click_events:io selected.entry.data.mail_id int 1 run scoreboard players get <mail_id> variable
execute if score <receiver_type_is_news_feed> variable matches 0 if score <attachment_slots_filled> variable matches 0..4 run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append value {text:"\n",color:"gray"}
execute if score <receiver_type_is_news_feed> variable matches 0 if score <attachment_slots_filled> variable matches 0..4 run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append value {text:"[Attach Item]",color:"dark_aqua",hover_event:{action:"show_text",value:{text:"Click to attach a held item to the mail",color:"dark_aqua"}},click_event:{}}
execute if score <receiver_type_is_news_feed> variable matches 0 if score <attachment_slots_filled> variable matches 0..4 run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents[-1].click_event set from storage pandamium.db.click_events:io selected.entry.click_event_root.click_event
execute if score <receiver_type_is_news_feed> variable matches 0 if score <attachment_slots_filled> variable matches 0..4 run function pandamium:utils/database/click_events/save
# remove attached items
execute if score <attachment_slots_filled> variable matches 1..5 run function pandamium:utils/database/click_events/load_new
execute if score <attachment_slots_filled> variable matches 1..5 run function pandamium:utils/database/click_events/modify/set_owner/from_self
execute if score <attachment_slots_filled> variable matches 1..5 run function pandamium:utils/database/click_events/modify/set_trigger {trigger:"mail"}
execute if score <attachment_slots_filled> variable matches 1..5 run data modify storage pandamium.db.click_events:io selected.entry.data.type set value "remove_all_items"
execute if score <attachment_slots_filled> variable matches 1..5 run execute store result storage pandamium.db.click_events:io selected.entry.data.mail_id int 1 run scoreboard players get <mail_id> variable
execute if score <attachment_slots_filled> variable matches 1..5 run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append value {text:"\n",color:"gray"}
execute if score <attachment_slots_filled> variable matches 1..5 run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append value {text:"[Remove Attached Items]",color:"red",hover_event:{action:"show_text",value:{text:"Click to remove all attached items",color:"red"}},click_event:{}}
execute if score <attachment_slots_filled> variable matches 1..5 run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents[-1].click_event set from storage pandamium.db.click_events:io selected.entry.click_event_root.click_event
execute if score <attachment_slots_filled> variable matches 1..5 run function pandamium:utils/database/click_events/save
# sender type modifiers (staff only) — same gates as the chat menu
execute unless data storage pandamium.db.mail:io selected.entry.sender.type run data modify storage pandamium.db.mail:io selected.entry.sender.type set value "player"
execute if score <receiver_type_is_player> variable matches 1 unless data storage pandamium.db.mail:io selected.entry.sender{type:"player"} run function pandamium:triggers/mail/dialog/build_prepare/modifier {button_type:"set_sender_type_to_player",button_text:"[Send as Player]",button_color:"aqua"}
execute if predicate pandamium:player/min_staff_perms/owner if score <receiver_type_is_player> variable matches 1 unless data storage pandamium.db.mail:io selected.entry.sender{type:"server"} run function pandamium:triggers/mail/dialog/build_prepare/modifier {button_type:"set_sender_type_to_server",button_text:"[Send as Server]",button_color:"#FF0000"}
execute if predicate pandamium:player/min_staff_perms/moderator if score <receiver_type_is_player> variable matches 1 unless data storage pandamium.db.mail:io selected.entry.sender{type:"staff"} run function pandamium:triggers/mail/dialog/build_prepare/modifier {button_type:"set_sender_type_to_staff",button_text:"[Send as Staff]",button_color:"yellow"}
execute if predicate pandamium:player/min_staff_perms/owner if score <receiver_type_is_player> variable matches 1 unless data storage pandamium.db.mail:io selected.entry{ephemeral:1b} run function pandamium:triggers/mail/dialog/build_prepare/modifier {button_type:"set_ephemeral",button_text:"[Set Ephemeral]",button_color:"#7AA4BB"}
execute if data storage pandamium.db.mail:io selected.entry.sender{type:"player"} run data remove storage pandamium.db.mail:io selected.entry.sender.type
# current message preview
execute if score <has_message> variable matches 1 run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:""},{text:"Message:\n",color:"gray"},{storage:"pandamium.db.mail:io",nbt:"selected.entry.data.message",interpret:true}],width:400}
# attachments preview
execute if score <attachment_slots_filled> variable matches 1.. run function pandamium:triggers/mail/dialog/build_prepare/attachments
# confirm send
scoreboard players set <has_content> variable 1
execute unless data storage pandamium.db.mail:io selected.entry.data.title unless data storage pandamium.db.mail:io selected.entry.data.message if score <attachment_slots_filled> variable matches 0 run scoreboard players set <has_content> variable 0
execute if score <has_content> variable matches 1 run function pandamium:utils/database/click_events/load_new
execute if score <has_content> variable matches 1 run function pandamium:utils/database/click_events/modify/set_owner/from_self
execute if score <has_content> variable matches 1 run function pandamium:utils/database/click_events/modify/set_trigger {trigger:"mail"}
execute if score <has_content> variable matches 1 run data modify storage pandamium.db.click_events:io selected.entry.data.type set value "confirm_send"
execute if score <has_content> variable matches 1 run execute store result storage pandamium.db.click_events:io selected.entry.data.mail_id int 1 run scoreboard players get <mail_id> variable
execute if score <has_content> variable matches 1 run data modify storage pandamium:temp confirm_click set from storage pandamium.db.click_events:io selected.entry.click_event_root.click_event
execute if score <has_content> variable matches 1 run function pandamium:utils/database/click_events/save
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:""},{text:"Confirm Send: ",color:"aqua",bold:true},{text:"[Confirm]",color:"dark_green",hover_event:{action:"show_text",value:{text:"Click to confirm that the details are correct and send the mail",color:"dark_green"}},click_event:{}}],width:400}
execute if score <has_content> variable matches 1 run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents[-1].click_event set from storage pandamium:temp confirm_click
execute if score <has_content> variable matches 0 run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents[-1] merge value {color:"gray",hover_event:{action:"show_text",value:{text:"You cannot send mail that has no content",color:"red"}}}
execute if score <has_content> variable matches 0 run data remove storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents[-1].click_event
# resolve storage refs in body (receiver/message text)
scoreboard players set <resolve_body.loop> variable 0
execute store result storage pandamium:templates macro.mail__open.id int 1 run scoreboard players get <resolve_body.loop> variable
execute if data storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[0] run function pandamium:triggers/mail/dialog/build_open/resolve_body/loop with storage pandamium:templates macro.mail__open
function pandamium:utils/show_dialog with storage pandamium:local functions."pandamium:triggers/mail/*"
