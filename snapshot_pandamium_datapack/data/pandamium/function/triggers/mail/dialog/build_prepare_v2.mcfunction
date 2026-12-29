# Prepare-to-send dialog v2 — mirrors triggers/mail/print_preparation_menu (chat) but in dialog format.
# Key change: Title is now a Modification button, not shown at the top.
# Needs <mail_id> variable set; mail:io selected holds the unsent draft entry.
# Arguments: none (uses <mail_id> score)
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
execute store success score <has_title> variable if data storage pandamium.db.mail:io selected.entry.data.title
# Clean up empty extras left by earlier style edits before the dialog interprets these components.
execute if data storage pandamium.db.mail:io selected.entry.data.title{extra:[]} run data remove storage pandamium.db.mail:io selected.entry.data.title.extra
execute if data storage pandamium.db.mail:io selected.entry.data.message{extra:[]} run data remove storage pandamium.db.mail:io selected.entry.data.message.extra
execute store result score <attachment_slots_filled> variable run data get storage pandamium.db.mail:io selected.entry.data.items
# Match the chat preview, including its help tooltip when the mail has no title.
data remove storage pandamium:temp display_title
data modify storage pandamium:temp display_title set from storage pandamium.db.mail:io selected.entry.data.title
execute unless data storage pandamium:temp display_title unless score <has_message> variable matches 1 if score <attachment_slots_filled> variable matches 1.. run data modify storage pandamium:temp display_title set value {text:"",extra:[{italic:true,text:"Mailed Items"},{text:" ",underlined:false},{text:"ℹ",color:"blue",underlined:false,hover_event:{action:"show_text",value:[{text:""},{text:"To send mail with a message and title, hold a book and quill when sending the mail and write your message on the first page with your title on the first line using markdown. For example:",color:"gray"},{text:"\n\n# Title Goes Here\nMessage goes here..."}]}}]}
execute unless data storage pandamium:temp display_title unless score <has_message> variable matches 1 unless score <attachment_slots_filled> variable matches 1.. run data modify storage pandamium:temp display_title set value {text:"",extra:[{italic:true,text:"Untitled Mail"},{text:" ",underlined:false},{text:"ℹ",color:"blue",underlined:false,hover_event:{action:"show_text",value:[{text:""},{text:"To set a title, write a heading using markdown on the first line of a Book and Quill, then hold it and click the \"Add Message\" button. For example:",color:"gray"},{text:"\n\n# Title Goes Here\nMessage goes here..."}]}}]}
execute unless data storage pandamium:temp display_title if score <has_message> variable matches 1 run data modify storage pandamium:temp display_title set value {text:"",extra:[{italic:true,text:"Untitled Mail"},{text:" ",underlined:false},{text:"ℹ",color:"blue",underlined:false,hover_event:{action:"show_text",value:[{text:""},{text:"To set a title, write a heading using markdown on the first line of a Book and Quill, then hold it and click the \"Edit Message\" button. For example:",color:"gray"},{text:"\n\n# Title Goes Here\nMessage goes here..."}]}}]}
# Dialog text comes from the Add/Edit Message textboxes, not book pages.
execute if score <has_title> variable matches 0 if score <has_message> variable matches 0 if score <attachment_slots_filled> variable matches 1.. run data modify storage pandamium:temp display_title.extra[2].hover_event.value[1].text set value "To add a title or message, click the message editor and type text into its textboxes. For example:"
execute if score <has_title> variable matches 0 if score <has_message> variable matches 0 if score <attachment_slots_filled> variable matches 0 run data modify storage pandamium:temp display_title.extra[2].hover_event.value[1].text set value "To add a title or message, click [Add a Message] and type text into the dialog textboxes. For example:"
execute if score <has_title> variable matches 0 if score <has_message> variable matches 1 run data modify storage pandamium:temp display_title.extra[2].hover_event.value[1].text set value "To add or edit a title or message, click [Edit Message] and type text into the dialog textboxes. For example:"
execute if score <has_title> variable matches 0 if score <has_message> variable matches 0 if score <attachment_slots_filled> variable matches 0 run data modify storage pandamium:temp display_title.extra[2].hover_event.value[2].text set value "\n\nTitle Goes Here\nMessage goes here..."
# stage dialog
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog set value {type:"minecraft:notice",title:"Mail",external_title:"Mail",body:[{type:"minecraft:plain_message",contents:[{text:"======== ",color:"aqua"},{text:"Mail",bold:true},{text:" ========"}],width:400},{type:"minecraft:plain_message",contents:[{text:"Preparing to Send Mail:",color:"aqua",bold:true}],width:400}],pause:false,after_action:"none",action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger mail set -49"}},columns:2}
execute if score @s id matches 7 run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.title set value "Femail"
execute if score @s id matches 7 run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.external_title set value "Femail"
execute if score @s id matches 7 run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[0].contents[1].text set value "Femail"
# Message preview order matches the chat preparation menu.
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:""},{text:"Title: ",color:"gray"},{storage:"pandamium:temp",nbt:"display_title",interpret:true}],width:400}
execute if score <has_message> variable matches 1 run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:""},{text:"Message:\n",color:"gray"},{storage:"pandamium.db.mail:io",nbt:"selected.entry.data.message",interpret:true}],width:400}
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:"To: ",color:"gray"}],width:400}
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append value {text:"",color:"aqua",extra:[]}
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents[-1].extra append from storage pandamium:temp receiver_display_name
data modify storage pandamium:temp sender_display_name set value {text:"You"}
execute if data storage pandamium.db.mail:io selected.entry.sender{type:"server"} run data modify storage pandamium:temp sender_display_name set value {text:"Server",color:"#FF0000"}
execute if data storage pandamium.db.mail:io selected.entry.sender{type:"staff"} run data modify storage pandamium:temp sender_display_name set value {text:"The Staff Team",color:"yellow"}
execute unless data storage pandamium:temp {sender_display_name:{text:"You"}} run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:"From: ",color:"gray"}],width:400}
execute unless data storage pandamium:temp {sender_display_name:{text:"You"}} run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append from storage pandamium:temp sender_display_name
execute if data storage pandamium.db.mail:io selected.entry{ephemeral:1b} run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:"Ephemeral: ",color:"gray"},{text:"True",color:"#7AA4BB"}],width:400}
execute if score <attachment_slots_filled> variable matches 1.. run function pandamium:triggers/mail/dialog/build_prepare/attachments
# modifications header
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:""},{text:"Modifications:",color:"aqua",bold:true}],width:400}
# --- Modification: Add/Edit Title ---
function pandamium:utils/database/click_events/load_new
function pandamium:utils/database/click_events/modify/set_owner/from_self
function pandamium:utils/database/click_events/modify/set_trigger {trigger:"mail"}
data modify storage pandamium.db.click_events:io selected.entry.data.type set value "set_message_v2"
execute store result storage pandamium.db.click_events:io selected.entry.data.mail_id int 1 run scoreboard players get <mail_id> variable
data modify storage pandamium.db.click_events:io selected.entry.data.mode set value "title"
data modify storage pandamium:temp title_button_click set from storage pandamium.db.click_events:io selected.entry.click_event_root.click_event
function pandamium:utils/database/click_events/save
data modify storage pandamium:temp title_button set value {text:"",color:"dark_aqua",hover_event:{action:"show_text",value:{text:"Click to write or edit your mail title",color:"dark_aqua"}},click_event:{}}
execute if score <has_title> variable matches 0 run data modify storage pandamium:temp title_button.text set value "[Add a Title]"
execute if score <has_title> variable matches 1 run data modify storage pandamium:temp title_button.text set value "[Edit Title]"
data modify storage pandamium:temp title_button.click_event set from storage pandamium:temp title_button_click
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append value {text:"\n\n",color:"gray"}
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append from storage pandamium:temp title_button
# --- Modification: Add/Edit Message ---
function pandamium:utils/database/click_events/load_new
function pandamium:utils/database/click_events/modify/set_owner/from_self
function pandamium:utils/database/click_events/modify/set_trigger {trigger:"mail"}
data modify storage pandamium.db.click_events:io selected.entry.data.type set value "set_message_v2"
execute store result storage pandamium.db.click_events:io selected.entry.data.mail_id int 1 run scoreboard players get <mail_id> variable
data modify storage pandamium.db.click_events:io selected.entry.data.mode set value "message"
data modify storage pandamium:temp message_button_click set from storage pandamium.db.click_events:io selected.entry.click_event_root.click_event
function pandamium:utils/database/click_events/save
data modify storage pandamium:temp message_button set value {text:"",color:"dark_aqua",hover_event:{action:"show_text",value:{text:"Click to write or edit your mail message",color:"dark_aqua"}},click_event:{}}
execute if score <has_message> variable matches 0 run data modify storage pandamium:temp message_button.text set value "[Add a Message]"
execute if score <has_message> variable matches 1 run data modify storage pandamium:temp message_button.text set value "[Edit Message]"
data modify storage pandamium:temp message_button.click_event set from storage pandamium:temp message_button_click
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append value {text:"\n",color:"gray"}
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append from storage pandamium:temp message_button
# --- Modification: Attach Item ---
execute if score <receiver_type_is_news_feed> variable matches 0 if score <attachment_slots_filled> variable matches 0..4 run function pandamium:utils/database/click_events/load_new
execute if score <receiver_type_is_news_feed> variable matches 0 if score <attachment_slots_filled> variable matches 0..4 run function pandamium:utils/database/click_events/modify/set_owner/from_self
execute if score <receiver_type_is_news_feed> variable matches 0 if score <attachment_slots_filled> variable matches 0..4 run function pandamium:utils/database/click_events/modify/set_trigger {trigger:"mail"}
execute if score <receiver_type_is_news_feed> variable matches 0 if score <attachment_slots_filled> variable matches 0..4 run data modify storage pandamium.db.click_events:io selected.entry.data.type set value "add_item"
execute if score <receiver_type_is_news_feed> variable matches 0 if score <attachment_slots_filled> variable matches 0..4 run execute store result storage pandamium.db.click_events:io selected.entry.data.mail_id int 1 run scoreboard players get <mail_id> variable
execute if score <receiver_type_is_news_feed> variable matches 0 if score <attachment_slots_filled> variable matches 0..4 run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append value {text:"\n",color:"gray"}
execute if score <receiver_type_is_news_feed> variable matches 0 if score <attachment_slots_filled> variable matches 0..4 run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append value {text:"[Attach Item]",color:"dark_aqua",hover_event:{action:"show_text",value:{text:"Click to attach a held item to the mail",color:"dark_aqua"}},click_event:{}}
execute if score <receiver_type_is_news_feed> variable matches 0 if score <attachment_slots_filled> variable matches 0..4 run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents[-1].click_event set from storage pandamium.db.click_events:io selected.entry.click_event_root.click_event
execute if score <receiver_type_is_news_feed> variable matches 0 if score <attachment_slots_filled> variable matches 0..4 run function pandamium:utils/database/click_events/save
# --- Modification: Remove Attached Items ---
execute if score <attachment_slots_filled> variable matches 1..5 run function pandamium:utils/database/click_events/load_new
execute if score <attachment_slots_filled> variable matches 1..5 run function pandamium:utils/database/click_events/modify/set_owner/from_self
execute if score <attachment_slots_filled> variable matches 1..5 run function pandamium:utils/database/click_events/modify/set_trigger {trigger:"mail"}
execute if score <attachment_slots_filled> variable matches 1..5 run data modify storage pandamium.db.click_events:io selected.entry.data.type set value "remove_all_items"
execute if score <attachment_slots_filled> variable matches 1..5 run execute store result storage pandamium.db.click_events:io selected.entry.data.mail_id int 1 run scoreboard players get <mail_id> variable
execute if score <attachment_slots_filled> variable matches 1..5 run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append value {text:"\n",color:"gray"}
execute if score <attachment_slots_filled> variable matches 1..5 run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append value {text:"[Remove Attached Items]",color:"red",hover_event:{action:"show_text",value:{text:"Click to remove all attached items",color:"red"}},click_event:{}}
execute if score <attachment_slots_filled> variable matches 1..5 run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents[-1].click_event set from storage pandamium.db.click_events:io selected.entry.click_event_root.click_event
execute if score <attachment_slots_filled> variable matches 1..5 run function pandamium:utils/database/click_events/save
# --- Modification: Sender Type (staff only) ---
execute unless data storage pandamium.db.mail:io selected.entry.sender.type run data modify storage pandamium.db.mail:io selected.entry.sender.type set value "player"
execute if score <receiver_type_is_player> variable matches 1 unless data storage pandamium.db.mail:io selected.entry.sender{type:"player"} run function pandamium:triggers/mail/dialog/build_prepare_v2/modifier {button_type:"set_sender_type_to_player",button_text:"[Send as Player]",button_color:"aqua"}
execute if predicate pandamium:player/min_staff_perms/owner if score <receiver_type_is_player> variable matches 1 unless data storage pandamium.db.mail:io selected.entry.sender{type:"server"} run function pandamium:triggers/mail/dialog/build_prepare_v2/modifier {button_type:"set_sender_type_to_server",button_text:"[Send as Server]",button_color:"#FF0000"}
execute if predicate pandamium:player/min_staff_perms/moderator if score <receiver_type_is_player> variable matches 1 unless data storage pandamium.db.mail:io selected.entry.sender{type:"staff"} run function pandamium:triggers/mail/dialog/build_prepare_v2/modifier {button_type:"set_sender_type_to_staff",button_text:"[Send as Staff]",button_color:"yellow"}
execute if predicate pandamium:player/min_staff_perms/owner if score <receiver_type_is_player> variable matches 1 unless data storage pandamium.db.mail:io selected.entry{ephemeral:1b} run function pandamium:triggers/mail/dialog/build_prepare_v2/modifier {button_type:"set_ephemeral",button_text:"[Set Ephemeral]",button_color:"#7AA4BB"}
execute if data storage pandamium.db.mail:io selected.entry.sender{type:"player"} run data remove storage pandamium.db.mail:io selected.entry.sender.type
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
# Save as Draft / Delete Draft buttons
execute store success score <is_saved_as_draft> variable if data storage pandamium.db.mail:io selected.entry{draft:1b}
execute if score <is_saved_as_draft> variable matches 1 run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.action.action.command set value "trigger mail set -4"
execute if score <is_saved_as_draft> variable matches 0 if score <has_content> variable matches 1 run function pandamium:utils/database/click_events/load_new
execute if score <is_saved_as_draft> variable matches 0 if score <has_content> variable matches 1 run function pandamium:utils/database/click_events/modify/set_owner/from_self
execute if score <is_saved_as_draft> variable matches 0 if score <has_content> variable matches 1 run function pandamium:utils/database/click_events/modify/set_trigger {trigger:"mail"}
execute if score <is_saved_as_draft> variable matches 0 if score <has_content> variable matches 1 run data modify storage pandamium.db.click_events:io selected.entry.data.type set value "save_as_draft"
execute if score <is_saved_as_draft> variable matches 0 if score <has_content> variable matches 1 run execute store result storage pandamium.db.click_events:io selected.entry.data.mail_id int 1 run scoreboard players get <mail_id> variable
execute if score <is_saved_as_draft> variable matches 0 if score <has_content> variable matches 1 run data modify storage pandamium:temp save_as_draft_click set from storage pandamium.db.click_events:io selected.entry.click_event_root.click_event
execute if score <is_saved_as_draft> variable matches 0 if score <has_content> variable matches 1 run function pandamium:utils/database/click_events/save
execute if score <is_saved_as_draft> variable matches 1 if score <attachment_slots_filled> variable matches 0 run function pandamium:utils/database/click_events/load_new
execute if score <is_saved_as_draft> variable matches 1 if score <attachment_slots_filled> variable matches 0 run function pandamium:utils/database/click_events/modify/set_owner/from_self
execute if score <is_saved_as_draft> variable matches 1 if score <attachment_slots_filled> variable matches 0 run function pandamium:utils/database/click_events/modify/set_trigger {trigger:"mail"}
execute if score <is_saved_as_draft> variable matches 1 if score <attachment_slots_filled> variable matches 0 run data modify storage pandamium.db.click_events:io selected.entry.data.type set value "delete_draft"
execute if score <is_saved_as_draft> variable matches 1 if score <attachment_slots_filled> variable matches 0 run execute store result storage pandamium.db.click_events:io selected.entry.data.mail_id int 1 run scoreboard players get <mail_id> variable
execute if score <is_saved_as_draft> variable matches 1 if score <attachment_slots_filled> variable matches 0 run data modify storage pandamium:temp delete_draft_click set from storage pandamium.db.click_events:io selected.entry.click_event_root.click_event
execute if score <is_saved_as_draft> variable matches 1 if score <attachment_slots_filled> variable matches 0 run function pandamium:utils/database/click_events/save
# Store real text components with click_event fields. The click event payload itself is
# not a text component and must never be used with interpret:true.
data modify storage pandamium:temp confirm_button set value {text:"",color:"dark_green",hover_event:{action:"show_text",value:[{text:"Click to ",color:"dark_green"},{text:"confirm",bold:true}," that the above\ndetails about your message are\ncorrect and ",{text:"send",bold:true}," it to ",{storage:"pandamium:temp",nbt:"receiver_display_name",interpret:true}]},extra:[{text:"[Confirm]",color:"dark_green"}]}
execute if score <has_content> variable matches 1 run data modify storage pandamium:temp confirm_button.click_event set from storage pandamium:temp confirm_click
execute if score <has_content> variable matches 0 run data modify storage pandamium:temp confirm_button merge value {color:"gray",hover_event:{action:"show_text",value:{text:"You cannot send mail that has no content",color:"red"}}}
execute if score <has_content> variable matches 0 run data modify storage pandamium:temp confirm_button.extra[0] merge value {color:"gray"}
data modify storage pandamium:temp secondary_button set value {text:"",color:"dark_aqua",hover_event:{action:"show_text",value:[{text:"Click to ",color:"dark_aqua"},{text:"save as draft",bold:true}]},extra:[{text:"[Save as Draft]",color:"dark_aqua"}]}
execute if score <is_saved_as_draft> variable matches 1 run data modify storage pandamium:temp secondary_button set value {text:"",color:"red",hover_event:{action:"show_text",value:[{text:"Click to ",color:"red"},{text:"delete draft",bold:true}]},extra:[{text:"[Delete Draft]",color:"red"}]}
execute if score <is_saved_as_draft> variable matches 0 if score <has_content> variable matches 1 run data modify storage pandamium:temp secondary_button.click_event set from storage pandamium:temp save_as_draft_click
execute if score <is_saved_as_draft> variable matches 1 if score <attachment_slots_filled> variable matches 0 run data modify storage pandamium:temp secondary_button.click_event set from storage pandamium:temp delete_draft_click
execute if score <is_saved_as_draft> variable matches 1 if score <attachment_slots_filled> variable matches 1.. run data modify storage pandamium:temp secondary_button merge value {color:"gray",hover_event:{action:"show_text",value:{text:"Remove all attachments to delete mail from drafts",color:"red"}}}
execute if score <is_saved_as_draft> variable matches 1 if score <attachment_slots_filled> variable matches 1.. run data modify storage pandamium:temp secondary_button.extra[0] merge value {color:"gray"}
execute if score <is_saved_as_draft> variable matches 0 if score <has_content> variable matches 0 run data modify storage pandamium:temp secondary_button merge value {color:"gray",hover_event:{action:"show_text",value:{text:"You cannot save mail that has no content",color:"red"}}}
execute if score <is_saved_as_draft> variable matches 0 if score <has_content> variable matches 0 run data modify storage pandamium:temp secondary_button.extra[0] merge value {color:"gray"}
data modify storage pandamium:temp confirm_line set value {type:"minecraft:plain_message",contents:[{text:""},{text:"\nConfirm Send: ",color:"aqua",bold:true}],width:400}
data modify storage pandamium:temp confirm_line.contents append from storage pandamium:temp confirm_button
data modify storage pandamium:temp confirm_line.contents append value {text:"  |  ",color:"green"}
data modify storage pandamium:temp confirm_line.contents append from storage pandamium:temp secondary_button
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append from storage pandamium:temp confirm_line
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:"======================",color:"aqua"}],width:400}
# resolve storage refs in body (receiver/message text)
scoreboard players set <resolve_body.loop> variable 0
execute store result storage pandamium:templates macro.mail__open.id int 1 run scoreboard players get <resolve_body.loop> variable
execute if data storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[0] run function pandamium:triggers/mail/dialog/build_open/resolve_body/loop with storage pandamium:templates macro.mail__open
function pandamium:utils/show_dialog with storage pandamium:local functions."pandamium:triggers/mail/*"
