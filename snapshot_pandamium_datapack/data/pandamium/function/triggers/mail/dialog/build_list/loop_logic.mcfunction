# arguments: id (macro.mail__entry.id)
# Appends one clickable mail entry to the dialog body, mirroring the chat
# print_inbox_outbox_menu/print_line: eyeball icon, hover preview, from/to line,
# sent time, read status, and attachments.
execute unless data storage pandamium:temp mail_ids[0] run return 0
data remove storage pandamium.db.mail:io selected
execute store result storage pandamium:templates macro.mail__entry.mail_id int 1 run data get storage pandamium:temp mail_ids[0].mail_id
function pandamium:utils/database/mail/load/from_mail_id with storage pandamium:templates macro.mail__entry
execute unless data storage pandamium.db.mail:io selected run return 0
data modify storage pandamium:temp entry_info set from storage pandamium.db.mail:io selected.entry
# Older styled text can contain an empty `extra` list, which Minecraft rejects as a chat
# component while resolving the dialog row. Drop only these empty lists before rendering.
execute if data storage pandamium:temp entry_info.data.title{extra:[]} run data remove storage pandamium:temp entry_info.data.title.extra
execute if data storage pandamium:temp entry_info.data.message{extra:[]} run data remove storage pandamium:temp entry_info.data.message.extra
execute if data storage pandamium:temp entry_info.data.preview{extra:[]} run data remove storage pandamium:temp entry_info.data.preview.extra
# filter receivers to only current player (self=1, inbox only - not news_feed/staff)
execute if predicate pandamium:mail_list_type/inbox if score <self> variable matches 1 run data modify storage pandamium:temp entry_info.receivers[].show set value 0b
$execute if predicate pandamium:mail_list_type/inbox if score <self> variable matches 1 run data modify storage pandamium:temp entry_info.receivers[{id:$(id)}].show set value 1b
execute if predicate pandamium:mail_list_type/inbox if score <self> variable matches 1 run data remove storage pandamium:temp entry_info.receivers[{show:0b}]
# access checks
$execute if predicate pandamium:mail_list_type/any_inbox if score <self> variable matches 1 unless data storage pandamium:temp entry_info{receiver_type:"news_feed"} unless data storage pandamium:temp entry_info{receiver_type:"staff"} unless data storage pandamium:temp entry_info.receivers[{id:$(id)}] run return 0
$execute if predicate pandamium:mail_list_type/outbox_or_drafts if score <self> variable matches 1 unless data storage pandamium:temp entry_info.sender{id:$(id)} run return 0
execute if predicate pandamium:mail_list_type/drafts unless data storage pandamium.db.mail:io selected.entry{sent:0b} run return 0
# read status
scoreboard players set <read> variable 1
$execute unless data storage pandamium:temp entry_info.receivers[{id:$(id),read:1b}] unless data storage pandamium:temp entry_info.indirect_receivers[{id:$(id),read:1b}] run scoreboard players set <read> variable 0
execute store result score <readers> variable if data storage pandamium:temp entry_info.receivers[{read:1b}]
execute store result score <indirect_readers> variable if data storage pandamium:temp entry_info.indirect_receivers[{read:1b}]
execute store result score <other_readers> variable run scoreboard players operation <readers> variable += <indirect_readers> variable
execute if score <read> variable matches 1 run scoreboard players remove <other_readers> variable 1
data modify storage pandamium:temp entry_info.read_status_colour set value {text:"",color:"white"}
execute if score <self> variable matches 1 if score <read> variable matches 1 unless predicate pandamium:mail_list_type/inbox run data modify storage pandamium:temp entry_info.read_status_colour set value {text:"",color:"gray"}
execute if score <self> variable matches 0 if score <readers> variable matches 1.. run data modify storage pandamium:temp entry_info.read_status_colour set value {text:"",color:"gray"}
# sender name
function pandamium:utils/get/display_name/from_id with storage pandamium:temp entry_info.sender
data modify storage pandamium:temp entry_info.sender.display_name set from storage pandamium:temp display_name
execute if data storage pandamium:temp entry_info.sender{type:"server"} run data modify storage pandamium:temp entry_info.sender.display_name set value {text:"Server",color:"#FF0000"}
execute if data storage pandamium:temp entry_info.sender{type:"staff"} run data modify storage pandamium:temp entry_info.sender.display_name set value {text:"The Staff Team",color:"yellow"}
# receiver display names (outbox / drafts / news feed / staff) — mirrors print_inbox_outbox_menu/loop_logic lines 30-32
execute if predicate pandamium:mail_list_type/any_outbox_or_drafts if data storage pandamium:temp entry_info{receiver_type:"news_feed"} run data modify storage pandamium:temp entry_info.receivers set value [{display_name:"News Feed"}]
execute if predicate pandamium:mail_list_type/any_outbox_or_drafts if data storage pandamium:temp entry_info{receiver_type:"staff"} run data modify storage pandamium:temp entry_info.receivers set value [{display_name:"The Staff Team"}]
execute if predicate pandamium:mail_list_type/any_outbox_or_drafts unless data storage pandamium:temp entry_info{receiver_type:"news_feed"} unless data storage pandamium:temp entry_info{receiver_type:"staff"} run function pandamium:triggers/mail/print_inbox_outbox_menu/get_player_display_names/main
# title
execute unless data storage pandamium:temp entry_info.data.title unless data storage pandamium:temp entry_info.data.message if data storage pandamium:temp entry_info.data.items[0] run data modify storage pandamium:temp entry_info.data.title set value {italic:true,text:"Mailed Items"}
execute unless data storage pandamium:temp entry_info.data.title run data modify storage pandamium:temp entry_info.data.title set value {italic:true,text:"Untitled Mail"}
# attachments
execute store success score <has_attached_items> variable if data storage pandamium:temp entry_info.data.items[0]
execute if score <has_attached_items> variable matches 1 run data modify storage pandamium:temp entry_info.data.items[].__taken__ set value 0b
execute if score <has_attached_items> variable matches 1 if data storage pandamium:temp entry_info.data.items[{taken:1b}] run data modify storage pandamium:temp entry_info.data.items[{taken:1b}].__taken__ set value 1b
execute if score <has_attached_items> variable matches 1 run data modify storage pandamium:temp entry_info.data.items[].__viewable__ set value 1b
execute unless predicate pandamium:mail_list_type/any_outbox if score <has_attached_items> variable matches 1 if data storage pandamium:temp entry_info.data.items[{private:{}}] run data modify storage pandamium:temp entry_info.data.items[{private:{}}].__viewable__ set value 0b
execute unless predicate pandamium:mail_list_type/any_outbox if score <has_attached_items> variable matches 1 store result storage pandamium:templates macro.id.id int 1 run scoreboard players get @s id
execute unless predicate pandamium:mail_list_type/any_outbox if score <has_attached_items> variable matches 1 run function pandamium:triggers/mail/print_inbox_outbox_menu/set_viewable_attachments with storage pandamium:templates macro.id
scoreboard players set <has_available_attached_items> variable 0
execute if score <has_attached_items> variable matches 1 if data storage pandamium:temp entry_info.data.items[{__viewable__:1b,__taken__:0b}] run scoreboard players set <has_available_attached_items> variable 1
scoreboard players set <has_viewable_attached_items> variable 0
execute if score <has_attached_items> variable matches 1 if data storage pandamium:temp entry_info.data.items[{__viewable__:1b}] run scoreboard players set <has_viewable_attached_items> variable 1
# suffix components
data modify storage pandamium:temp entry_info.display_suffix_components set value [""]
execute if data storage pandamium:temp entry_info{automated:1b} run data modify storage pandamium:temp entry_info.display_suffix_components append value {text:" 🤖",color:"gray",hover_event:{action:"show_text",value:{text:"This mail was sent automatically by the server.",color:"gray"}}}
execute if predicate pandamium:mail_list_type/any_inbox if score <has_available_attached_items> variable matches 1 run data modify storage pandamium:temp entry_info.display_suffix_components append value {text:" ⚠",color:"green",hover_event:{action:"show_text",value:{text:"Attached Items!",color:"green"}}}
# display info components (hover preview)
data modify storage pandamium:temp entry_info.display_info_components set value []
execute if predicate pandamium:mail_list_type/any_outbox_or_drafts if data storage pandamium:temp entry_info.data.message run data modify storage pandamium:temp entry_info.display_info_components append value {text:"",extra:[{text:"Message:\n",color:"gray"},{storage:"pandamium:temp",nbt:"entry_info.data.message",interpret:true}]}
execute if predicate pandamium:mail_list_type/any_inbox if score <self> variable matches 1 if data storage pandamium:temp entry_info.data.preview if data storage pandamium:temp entry_info.data{full_preview:1b} run data modify storage pandamium:temp entry_info.display_info_components append value {text:"",extra:[{text:"Message:\n",color:"gray"},{storage:"pandamium:temp",nbt:"entry_info.data.preview",interpret:true}]}
execute if predicate pandamium:mail_list_type/any_inbox if score <self> variable matches 1 if data storage pandamium:temp entry_info.data.preview unless data storage pandamium:temp entry_info.data{full_preview:1b} run data modify storage pandamium:temp entry_info.display_info_components append value {text:"",extra:[{text:"Message Preview:\n",color:"gray"},{storage:"pandamium:temp",nbt:"entry_info.data.preview",interpret:true},{text:"...",color:"gray"}]}
execute if predicate pandamium:mail_list_type/any_inbox if score <self> variable matches 0 run data modify storage pandamium:temp entry_info.display_info_components append value {text:"",extra:[{text:"Message:\n",color:"gray"},{storage:"pandamium:temp",nbt:"entry_info.data.message",interpret:true}]}
execute if score <has_viewable_attached_items> variable matches 1 run data modify storage pandamium:temp entry_info.data.items prepend value {name:"",__viewable__:1b,taken:1b,__taken__:0b,__dummy__:1b}
execute if score <has_viewable_attached_items> variable matches 1 run data modify storage pandamium:temp entry_info.display_info_components append value {text:"",extra:[{text:"\nAttachments:",color:"gray"},{storage:"pandamium:temp",nbt:"entry_info.data.items[{taken:1b}].name",interpret:true,strikethrough:true,separator:{text:"\n• ",color:"gray",strikethrough:false}},{storage:"pandamium:temp",nbt:"entry_info.data.items[{__taken__:0b}].name",interpret:true,separator:{text:"\n• ",color:"gray"}}]}
execute if score <has_viewable_attached_items> variable matches 1 unless data storage pandamium:temp entry_info.display_info_components[1] run data modify storage pandamium:temp entry_info.display_info_components[0].extra[0].text set value "Attachments:"
# read status text (inbox, viewed by owner)
execute if score <self> variable matches 1 if predicate pandamium:mail_list_type/any_inbox unless predicate pandamium:mail_list_type/news_feed_inbox if score <readers> variable matches 0 run data modify storage pandamium:temp entry_info.display_info_components append value {text:"\nUnopened",color:"dark_gray"}
execute if score <self> variable matches 1 if predicate pandamium:mail_list_type/any_inbox unless predicate pandamium:mail_list_type/news_feed_inbox if score <readers> variable matches 1 if score <read> variable matches 0 run data modify storage pandamium:temp entry_info.display_info_components append value {text:"\nOpened by 1 other person",color:"dark_gray"}
execute if score <self> variable matches 1 if predicate pandamium:mail_list_type/any_inbox unless predicate pandamium:mail_list_type/news_feed_inbox if score <readers> variable matches 1 if score <read> variable matches 1 run data modify storage pandamium:temp entry_info.display_info_components append value {text:"\nOpened",color:"dark_gray"}
execute if score <self> variable matches 1 if predicate pandamium:mail_list_type/any_inbox unless predicate pandamium:mail_list_type/news_feed_inbox if score <readers> variable matches 2.. if score <read> variable matches 0 if score <other_readers> variable matches 1 run data modify storage pandamium:temp entry_info.display_info_components append value {text:"\nOpened by 1 other person",color:"dark_gray"}
execute if score <self> variable matches 1 if predicate pandamium:mail_list_type/any_inbox unless predicate pandamium:mail_list_type/news_feed_inbox if score <readers> variable matches 2.. if score <read> variable matches 1 if score <other_readers> variable matches 1 run data modify storage pandamium:temp entry_info.display_info_components append value {text:"\nOpened by you and 1 other person",color:"dark_gray"}
execute if score <self> variable matches 1 if predicate pandamium:mail_list_type/any_inbox unless predicate pandamium:mail_list_type/news_feed_inbox if score <readers> variable matches 2.. if score <read> variable matches 0 if score <other_readers> variable matches 2.. run data modify storage pandamium:temp entry_info.display_info_components append value {text:"\nOpened by ",extra:[{score:{name:"<other_readers>",objective:"variable"}},{text:" other people"}],color:"dark_gray"}
execute if score <self> variable matches 1 if predicate pandamium:mail_list_type/any_inbox unless predicate pandamium:mail_list_type/news_feed_inbox if score <readers> variable matches 2.. if score <read> variable matches 1 if score <other_readers> variable matches 2.. run data modify storage pandamium:temp entry_info.display_info_components append value {text:"\nOpened by you and ",extra:[{score:{name:"<other_readers>",objective:"variable"}},{text:" other people"}],color:"dark_gray"}
# mail_id debug line (mirrors chat menu lines 74-75; resolved during flattening below)
execute if score @s send_extra_debug_info matches 2.. run data modify storage pandamium:temp entry_info.display_info_components append value {text:"\nmail_id: ",color:"dark_gray",extra:[""]}
execute if score @s send_extra_debug_info matches 2.. run data modify storage pandamium:temp entry_info.display_info_components[-1].extra[0] set string storage pandamium:temp entry_info.mail_id
execute if data storage pandamium:temp entry_info.display_info_components[0].text run data modify storage pandamium:temp entry_info.display_info_components[0].text set string storage pandamium:temp entry_info.display_info_components[0].text 1
# time
function pandamium:triggers/mail/get_time_phrase
data modify storage do:io input set from storage pandamium:temp time_phrase
function do:text/resolve
data modify storage pandamium:temp time_phrase_component set from storage do:io output
# click event: open_mail with this mail_id
execute store result score <mail_id> variable run data get storage pandamium.db.mail:io selected.entry.mail_id
function pandamium:utils/database/click_events/load_new
function pandamium:utils/database/click_events/modify/set_owner/from_self
function pandamium:utils/database/click_events/modify/set_trigger {trigger:"mail"}
data modify storage pandamium.db.click_events:io selected.entry.data.type set value "open_mail"
execute store result storage pandamium.db.click_events:io selected.entry.data.mail_id int 1 run scoreboard players get <mail_id> variable
# store return info so build_open's done button goes back to this list
data modify storage pandamium.db.click_events:io selected.entry.data.return_type set from storage pandamium:temp type
execute store result storage pandamium.db.click_events:io selected.entry.data.return_self int 1 run scoreboard players get <self> variable
# click event component: read before save removes selected
data modify storage pandamium:temp click_event_component set from storage pandamium.db.click_events:io selected.entry.click_event_root.click_event
function pandamium:utils/database/click_events/save
# entry component: root text with hover preview
data modify storage pandamium:temp entry_component set value {text:"",color:"white",extra:[]}
# Build the same hover text as the chat entry. Outbox entries show a preview with no
# click instruction; other list types identify the action and use its chat color.
data modify storage pandamium:temp hover_preview set value [{text:""}]
execute if predicate pandamium:mail_list_type/inbox if data storage pandamium:temp entry_info{ephemeral:1b} run data modify storage pandamium:temp hover_preview append value {text:"Click to view ephemeral mail\n",color:"#7AA4BB"}
execute if predicate pandamium:mail_list_type/inbox unless data storage pandamium:temp entry_info{ephemeral:1b} run data modify storage pandamium:temp hover_preview append value {text:"Click to view mail\n",color:"blue"}
execute if predicate pandamium:mail_list_type/drafts run data modify storage pandamium:temp hover_preview append value {text:"Click to view, modify, send, or delete draft\n",color:"yellow"}
execute if predicate pandamium:mail_list_type/news_feed_inbox run data modify storage pandamium:temp hover_preview append value {text:"Click to view post\n",color:"blue"}
execute if predicate pandamium:mail_list_type/staff_inbox if data storage pandamium:temp entry_info{ephemeral:1b} run data modify storage pandamium:temp hover_preview append value {text:"Click to view ephemeral mail\n",color:"#7AA4BB"}
execute if predicate pandamium:mail_list_type/staff_inbox unless data storage pandamium:temp entry_info{ephemeral:1b} run data modify storage pandamium:temp hover_preview append value {text:"Click to view mail\n",color:"blue"}
data modify storage pandamium:temp hover_preview append from storage pandamium:temp entry_info.display_info_components[]
data modify storage pandamium:temp entry_component merge value {hover_event:{action:"show_text",value:[]}}
data modify storage pandamium:temp entry_component.hover_event.value append from storage pandamium:temp hover_preview[]
# click event
execute unless predicate pandamium:mail_list_type/any_outbox run data modify storage pandamium:temp entry_component.click_event set from storage pandamium:temp click_event_component
# eyeball icon + title + suffix
data modify storage pandamium:temp view_icon set value {text:"[👁]",color:"blue"}
execute if predicate pandamium:mail_list_type/drafts run data modify storage pandamium:temp view_icon.color set value "yellow"
execute if predicate pandamium:mail_list_type/any_outbox run data modify storage pandamium:temp view_icon.color set value "dark_gray"
execute if score <self> variable matches 0 run data modify storage pandamium:temp view_icon.color set value "dark_gray"
execute if data storage pandamium:temp entry_info{ephemeral:1b} if predicate pandamium:mail_list_type/any_inbox run data modify storage pandamium:temp view_icon.color set value "#7AA4BB"
data modify storage pandamium:temp entry_component.extra append from storage pandamium:temp view_icon
data modify storage pandamium:temp entry_component.extra[-1].extra append value {text:" "}
data modify storage pandamium:temp entry_component.extra[-1].extra append from storage pandamium:temp entry_info.read_status_colour
data modify storage pandamium:temp entry_component.extra[-1].extra[-1].extra append from storage pandamium:temp entry_info.data.title
execute if data storage pandamium:temp entry_info.display_suffix_components[0] run data modify storage pandamium:temp entry_component.extra[-1].extra append from storage pandamium:temp entry_info.display_suffix_components[]
# from / to line (drafts show "to:" too, like the chat menu — type 3 = drafts)
scoreboard players set <show_to> variable 0
execute if predicate pandamium:mail_list_type/any_outbox run scoreboard players set <show_to> variable 1
execute if predicate pandamium:mail_list_type/drafts run scoreboard players set <show_to> variable 1
execute if predicate pandamium:mail_list_type/news_feed_inbox run data modify storage pandamium:temp entry_component.extra append value {text:"\n └ posted ",color:"gray",extra:[]}
execute if predicate pandamium:mail_list_type/news_feed_inbox run data modify storage pandamium:temp entry_component.extra[-1].extra append from storage pandamium:temp time_phrase_component
execute unless predicate pandamium:mail_list_type/news_feed_inbox if score <show_to> variable matches 1 run data modify storage pandamium:temp entry_component.extra append value {text:"\n └ to: ",color:"gray"}
execute unless predicate pandamium:mail_list_type/news_feed_inbox if score <show_to> variable matches 1 run data modify storage pandamium:temp entry_component.extra append value {text:"",color:"aqua",extra:[{storage:"pandamium:temp",nbt:"entry_info.receivers[].display_name",interpret:true,separator:{text:", ",color:"white"}}]}
execute unless predicate pandamium:mail_list_type/news_feed_inbox if score <show_to> variable matches 0 run data modify storage pandamium:temp entry_component.extra append value {text:"\n └ from: ",color:"gray"}
execute unless predicate pandamium:mail_list_type/news_feed_inbox if score <show_to> variable matches 0 run data modify storage pandamium:temp entry_component.extra append value {text:"",color:"aqua",extra:[{storage:"pandamium:temp",nbt:"entry_info.sender.display_name",interpret:true}]}
# Sent / created time hover, matching the chat menu.
execute unless predicate pandamium:mail_list_type/news_feed_inbox run data modify storage pandamium:temp entry_component.extra append value {text:" ",color:"white"}
execute unless predicate pandamium:mail_list_type/news_feed_inbox run data modify storage pandamium:temp entry_component.extra append value {text:"[⌚]",color:"dark_gray"}
execute unless predicate pandamium:mail_list_type/news_feed_inbox run data modify storage pandamium:temp entry_component.extra[-1] merge value {hover_event:{action:"show_text",value:[{text:"Sent "}]}}
execute if predicate pandamium:mail_list_type/drafts run data modify storage pandamium:temp entry_component.extra[-1].hover_event.value[0].text set value "Created "
execute unless predicate pandamium:mail_list_type/news_feed_inbox run data modify storage pandamium:temp entry_component.extra[-1].hover_event.value append from storage pandamium:temp time_phrase_component
# flatten the clock tooltip (time_phrase can contain score components)
execute unless predicate pandamium:mail_list_type/news_feed_inbox run data modify storage do:io input set from storage pandamium:temp entry_component.extra[-1].hover_event.value
execute unless predicate pandamium:mail_list_type/news_feed_inbox run function do:text/resolve
execute unless predicate pandamium:mail_list_type/news_feed_inbox run data modify storage pandamium:temp entry_component.extra[-1].hover_event.value set from storage do:io output
# Dialogs cannot resolve storage/score components. Flatten the complete entry and then restore
# its command click event so sender/to names and the hover preview are literal components.
data remove storage pandamium:temp entry_click_event
execute if data storage pandamium:temp entry_component.click_event run data modify storage pandamium:temp entry_click_event set from storage pandamium:temp entry_component.click_event
data modify storage do:io input set from storage pandamium:temp entry_component
function do:text/resolve
data modify storage pandamium:temp entry_component set from storage do:io output
execute if data storage pandamium:temp entry_click_event run data modify storage pandamium:temp entry_component.click_event set from storage pandamium:temp entry_click_event
# append to dialog body
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[],width:400}
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append from storage pandamium:temp entry_component
