# Draft modification dialog — mirrors triggers/mail/print_preparation_menu (chat) but as a
# dialog. Runs after click_events/open_mail/main loaded the draft into mail:io selected.
# data.mail_id holds the mail id. Click buttons reuse the existing click-event pipeline.
# <mail_id> variable must be set before calling.
scoreboard players set @s font.dialog_active 1
scoreboard players reset @s mail
# --- info lines (resolved to literal text; dialogs cannot resolve storage:/score:) ---
execute store success score <has_message> variable if data storage pandamium.db.mail:io selected.entry.data.message
execute if data storage pandamium.db.mail:io selected.entry.data.title{extra:[]} run data remove storage pandamium.db.mail:io selected.entry.data.title.extra
execute if data storage pandamium.db.mail:io selected.entry.data.message{extra:[]} run data remove storage pandamium.db.mail:io selected.entry.data.message.extra
data remove storage pandamium:temp display_title
data modify storage pandamium:temp display_title set from storage pandamium.db.mail:io selected.entry.data.title
execute unless data storage pandamium:temp display_title run data modify storage pandamium:temp display_title set value {italic:true,text:"Untitled Mail"}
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
execute store result score <attachment_slots_filled> variable run data get storage pandamium.db.mail:io selected.entry.data.items
# --- stage dialog ---
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog set value {type:"minecraft:notice",title:"Draft",external_title:"Draft",body:[],pause:false,after_action:"none",action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger mail set -49"}},columns:2}
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:""},{text:"Title: ",color:"gray"},{storage:"pandamium:temp",nbt:"display_title",interpret:true}],width:400}
execute if score <has_message> variable matches 1 run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:""},{text:"Message:\n",color:"gray"},{storage:"pandamium.db.mail:io",nbt:"selected.entry.data.message",interpret:true}],width:400}
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:"To: ",color:"gray"},{text:"",color:"aqua",extra:[{storage:"pandamium:temp",nbt:"receiver_display_name",interpret:true}]}],width:400}
execute if score <attachment_slots_filled> variable matches 1.. run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:"Attachments:",color:"gray"}],width:400}
execute if score <attachment_slots_filled> variable matches 1.. run function pandamium:triggers/mail/dialog/build_draft/attachments
# --- modification buttons (reuses the same click-event pipeline as the chat menu) ---
data modify storage pandamium:temp modification_buttons set value []
# set_message
function pandamium:utils/database/click_events/load_new
function pandamium:utils/database/click_events/modify/set_owner/from_self
function pandamium:utils/database/click_events/modify/set_trigger {trigger: "mail"}
data modify storage pandamium.db.click_events:io selected.entry.data.type set value "set_message_v2"
data modify storage pandamium.db.click_events:io selected.entry.data.mode set value "full"
execute store result storage pandamium.db.click_events:io selected.entry.data.mail_id int 1 run scoreboard players get <mail_id> variable
execute if score <has_message> variable matches 0 run data modify storage pandamium:temp modification_buttons append value {text:"[Add a Message]",color:"dark_aqua",hover_event:{action:"show_text",value:[{text:"Click to add a message and title to your mail",color:"dark_aqua"}]}}
execute if score <has_message> variable matches 1 run data modify storage pandamium:temp modification_buttons append value {text:"[Edit Message]",color:"dark_aqua",hover_event:{action:"show_text",value:[{text:"Click to edit your mail's message and title",color:"dark_aqua"}]}}
data modify storage pandamium:temp modification_buttons[-1].click_event set from storage pandamium.db.click_events:io selected.entry.click_event_root.click_event
function pandamium:utils/database/click_events/save
# add_item
execute if score <receiver_type_is_news_feed> variable matches 0 if score <attachment_slots_filled> variable matches 0..4 run function pandamium:utils/database/click_events/load_new
execute if score <receiver_type_is_news_feed> variable matches 0 if score <attachment_slots_filled> variable matches 0..4 run function pandamium:utils/database/click_events/modify/set_owner/from_self
execute if score <receiver_type_is_news_feed> variable matches 0 if score <attachment_slots_filled> variable matches 0..4 run function pandamium:utils/database/click_events/modify/set_trigger {trigger: "mail"}
execute if score <receiver_type_is_news_feed> variable matches 0 if score <attachment_slots_filled> variable matches 0..4 run data modify storage pandamium.db.click_events:io selected.entry.data.type set value "add_item"
execute if score <receiver_type_is_news_feed> variable matches 0 if score <attachment_slots_filled> variable matches 0..4 run execute store result storage pandamium.db.click_events:io selected.entry.data.mail_id int 1 run scoreboard players get <mail_id> variable
execute if score <receiver_type_is_news_feed> variable matches 0 if score <attachment_slots_filled> variable matches 0..4 run data modify storage pandamium:temp modification_buttons append value {text:"[Attach Item]",color:"dark_aqua",hover_event:{action:"show_text",value:[{text:"Click to attach a held item to the mail",color:"dark_aqua"}]}}
execute if score <receiver_type_is_news_feed> variable matches 0 if score <attachment_slots_filled> variable matches 0..4 run data modify storage pandamium:temp modification_buttons[-1].click_event set from storage pandamium.db.click_events:io selected.entry.click_event_root.click_event
execute if score <receiver_type_is_news_feed> variable matches 0 if score <attachment_slots_filled> variable matches 0..4 run function pandamium:utils/database/click_events/save
# remove_all_items
execute if score <attachment_slots_filled> variable matches 1..5 run function pandamium:utils/database/click_events/load_new
execute if score <attachment_slots_filled> variable matches 1..5 run function pandamium:utils/database/click_events/modify/set_owner/from_self
execute if score <attachment_slots_filled> variable matches 1..5 run function pandamium:utils/database/click_events/modify/set_trigger {trigger: "mail"}
execute if score <attachment_slots_filled> variable matches 1..5 run data modify storage pandamium.db.click_events:io selected.entry.data.type set value "remove_all_items"
execute if score <attachment_slots_filled> variable matches 1..5 run execute store result storage pandamium.db.click_events:io selected.entry.data.mail_id int 1 run scoreboard players get <mail_id> variable
execute if score <attachment_slots_filled> variable matches 1..5 run data modify storage pandamium:temp modification_buttons append value {text:"[Remove Attached Items]",color:"red",hover_event:{action:"show_text",value:[{text:"Click to remove all attached items",color:"red"}]}}
execute if score <attachment_slots_filled> variable matches 1..5 run data modify storage pandamium:temp modification_buttons[-1].click_event set from storage pandamium.db.click_events:io selected.entry.click_event_root.click_event
execute if score <attachment_slots_filled> variable matches 1..5 run function pandamium:utils/database/click_events/save
# confirm_send / save_as_draft / delete_draft
scoreboard players set <has_content> variable 1
execute unless data storage pandamium.db.mail:io selected.entry.data.title unless data storage pandamium.db.mail:io selected.entry.data.message if score <attachment_slots_filled> variable matches 0 run scoreboard players set <has_content> variable 0
execute if score <has_content> variable matches 1 run function pandamium:utils/database/click_events/load_new
execute if score <has_content> variable matches 1 run function pandamium:utils/database/click_events/modify/set_owner/from_self
execute if score <has_content> variable matches 1 run function pandamium:utils/database/click_events/modify/set_trigger {trigger: "mail"}
execute if score <has_content> variable matches 1 run data modify storage pandamium.db.click_events:io selected.entry.data.type set value "confirm_send"
execute if score <has_content> variable matches 1 run execute store result storage pandamium.db.click_events:io selected.entry.data.mail_id int 1 run scoreboard players get <mail_id> variable
execute if score <has_content> variable matches 1 run data modify storage pandamium:temp confirm_send_click_event set from storage pandamium.db.click_events:io selected.entry.click_event_root.click_event
execute if score <has_content> variable matches 1 run function pandamium:utils/database/click_events/save
execute if score <has_content> variable matches 0 run data modify storage pandamium:temp confirm_send_click_event set value {}
# delete_draft (drafts always have draft:1b)
execute if score <attachment_slots_filled> variable matches 0 run function pandamium:utils/database/click_events/load_new
execute if score <attachment_slots_filled> variable matches 0 run function pandamium:utils/database/click_events/modify/set_owner/from_self
execute if score <attachment_slots_filled> variable matches 0 run function pandamium:utils/database/click_events/modify/set_trigger {trigger: "mail"}
execute if score <attachment_slots_filled> variable matches 0 run data modify storage pandamium.db.click_events:io selected.entry.data.type set value "delete_draft"
execute if score <attachment_slots_filled> variable matches 0 run execute store result storage pandamium.db.click_events:io selected.entry.data.mail_id int 1 run scoreboard players get <mail_id> variable
execute if score <attachment_slots_filled> variable matches 0 run data modify storage pandamium:temp delete_draft_click_event set from storage pandamium.db.click_events:io selected.entry.click_event_root.click_event
execute if score <attachment_slots_filled> variable matches 0 run function pandamium:utils/database/click_events/save
execute if score <attachment_slots_filled> variable matches 1.. run data modify storage pandamium:temp delete_draft_click_event set value {}
# --- render buttons into the dialog body (click_event components are plain components) ---
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:""},{text:"Modifications:",color:"aqua",bold:true}],width:400}
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append from storage pandamium:temp modification_buttons
# confirm / delete line
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:""},{text:"Confirm Send: ",color:"aqua",bold:true},{text:"[Confirm]",color:"dark_green",hover_event:{action:"show_text",value:{text:"Click to confirm that the details about your message are correct and send it",color:"dark_green"}},click_event:{}},{text:"  |  ",color:"green"},{text:"[Delete Draft]",color:"red",hover_event:{action:"show_text",value:{text:"Click to delete this draft",color:"red"}}}],width:400}
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents[-3].click_event set from storage pandamium:temp confirm_send_click_event
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents[-1].click_event set from storage pandamium:temp delete_draft_click_event
execute unless data storage pandamium:temp confirm_send_click_event.click_event.action run data remove storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents[-3].click_event
execute unless data storage pandamium:temp delete_draft_click_event.click_event.action run data remove storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents[-1].click_event
# resolve storage: refs in body (title/message/receiver names)
scoreboard players set <resolve_body.loop> variable 0
execute store result storage pandamium:templates macro.mail__open.id int 1 run scoreboard players get <resolve_body.loop> variable
execute if data storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[0] run function pandamium:triggers/mail/dialog/build_open/resolve_body/loop with storage pandamium:templates macro.mail__open
function pandamium:utils/show_dialog with storage pandamium:local functions."pandamium:triggers/mail/*"
