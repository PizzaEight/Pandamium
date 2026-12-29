# View a single mail dialog — mirrors triggers/mail/print_received_mail_menu (chat).
# Called from click_events/open_mail/main which sets @s mail to the open value and passes
# macro.mail__open.id = the viewer's id.
scoreboard players set @s font.dialog_active 1
scoreboard players operation <mail_id> variable = @s mail
scoreboard players reset @s mail
scoreboard players set <neg> variable 0
scoreboard players operation <neg> variable -= <mail_id> variable
scoreboard players remove <neg> variable 2000000
execute store result storage pandamium:temp mail_open_id int 1 run scoreboard players get <neg> variable
execute store result storage pandamium:templates macro.mail_id.mail_id int 1 run scoreboard players get <neg> variable
function pandamium:utils/database/mail/load/from_mail_id with storage pandamium:templates macro.mail_id
execute unless data storage pandamium.db.mail:io selected run return run function pandamium:triggers/mail/dialog/build_open_notfound
data modify storage pandamium:temp entry_info set from storage pandamium.db.mail:io selected.entry
# Empty component `extra` lists are invalid in chat component codecs. Remove them from the
# dialog's copy before resolving title/message previews.
execute if data storage pandamium:temp entry_info.data.title{extra:[]} run data remove storage pandamium:temp entry_info.data.title.extra
execute if data storage pandamium:temp entry_info.data.message{extra:[]} run data remove storage pandamium:temp entry_info.data.message.extra
execute if data storage pandamium.db.mail:io selected.entry.data.title{extra:[]} run data remove storage pandamium.db.mail:io selected.entry.data.title.extra
execute if data storage pandamium.db.mail:io selected.entry.data.message{extra:[]} run data remove storage pandamium.db.mail:io selected.entry.data.message.extra
# Keep the originating mailbox while later action buttons replace the selected click event.
data remove storage pandamium:temp mail_open_return_type
data remove storage pandamium:temp mail_open_return_self
execute if data storage pandamium.db.click_events:io selected.entry.data.return_type run data modify storage pandamium:temp mail_open_return_type set from storage pandamium.db.click_events:io selected.entry.data.return_type
execute if data storage pandamium.db.click_events:io selected.entry.data.return_self run data modify storage pandamium:temp mail_open_return_self set from storage pandamium.db.click_events:io selected.entry.data.return_self
# access: must be a receiver, the sender, or allowed to view news_feed/staff broadcasts
$execute store success score <is_receiver> variable if data storage pandamium.db.mail:io selected.entry.receivers[{id:$(id)}]
$execute store success score <is_sender> variable if data storage pandamium.db.mail:io selected.entry.sender{id:$(id)}
scoreboard players set <is_broadcast_view> variable 0
execute if data storage pandamium.db.mail:io selected.entry{receiver_type:"news_feed"} run scoreboard players set <is_broadcast_view> variable 1
execute if score <is_broadcast_view> variable matches 0 if predicate pandamium:player/min_staff_perms/helper if data storage pandamium.db.mail:io selected.entry{receiver_type:"staff"} run scoreboard players set <is_broadcast_view> variable 1
execute unless score <is_receiver> variable matches 1 unless score <is_sender> variable matches 1 unless score <is_broadcast_view> variable matches 1 run return run function pandamium:triggers/mail/dialog/build_open_noaccess
# sender, recipients, and time (same display values as print_received_mail_menu)
scoreboard players set <sent_by_player> variable 1
execute if data storage pandamium.db.mail:io selected.entry.sender.type unless data storage pandamium.db.mail:io selected.entry.sender{type:"player"} run scoreboard players set <sent_by_player> variable 0
data remove storage pandamium:temp sender_display_name
execute if score <sent_by_player> variable matches 1 store result score <id> variable run data get storage pandamium.db.mail:io selected.entry.sender.id
execute if score <sent_by_player> variable matches 1 store result storage pandamium:templates macro.id.id int 1 run scoreboard players get <id> variable
execute if score <sent_by_player> variable matches 1 as @a[predicate=pandamium:matches_id,limit=1] run function pandamium:triggers/mail/dialog/build_open/resolve_sender
execute if score <sent_by_player> variable matches 1 unless data storage pandamium:temp sender_display_name run function pandamium:utils/get/username/from_id with storage pandamium:templates macro.id
execute if score <sent_by_player> variable matches 1 unless data storage pandamium:temp sender_display_name if data storage pandamium:temp username run function pandamium:triggers/mail/dialog/build_open/resolve_sender_offline
execute if score <sent_by_player> variable matches 1 unless data storage pandamium:temp sender_display_name run data modify storage pandamium:temp sender_display_name set value {text:"Unknown"}
execute if score <sent_by_player> variable matches 0 run data modify storage pandamium:temp sender_display_name set value {text:"Unknown"}
execute if data storage pandamium:temp entry_info.sender{type:"server"} run data modify storage pandamium:temp sender_display_name set value {text:"Server",color:"#FF0000"}
execute if data storage pandamium:temp entry_info.sender{type:"staff"} run data modify storage pandamium:temp sender_display_name set value {text:"The Staff Team",color:"yellow"}
execute store result score <number_of_other_receivers> variable if data storage pandamium.db.mail:io selected.entry.receivers[]
scoreboard players remove <number_of_other_receivers> variable 1
execute if score <number_of_other_receivers> variable matches ..-1 run scoreboard players set <number_of_other_receivers> variable 0
execute if data storage pandamium.db.mail:io selected.entry{receiver_type:"news_feed"} run data modify storage pandamium:temp receiver_display_name set value {text:"All Players"}
execute unless data storage pandamium.db.mail:io selected.entry{receiver_type:"news_feed"} if score <number_of_other_receivers> variable matches 0 run data modify storage pandamium:temp receiver_display_name set value {text:"You"}
execute unless data storage pandamium.db.mail:io selected.entry{receiver_type:"news_feed"} if score <number_of_other_receivers> variable matches 1 run data modify storage pandamium:temp receiver_display_name set value {text:"You and 1 other"}
execute unless data storage pandamium.db.mail:io selected.entry{receiver_type:"news_feed"} if score <number_of_other_receivers> variable matches 2.. run data modify storage pandamium:temp receiver_display_name set value {text:"You and ",extra:[{score:{name:"<number_of_other_receivers>",objective:"variable"}},{text:" others"}]}
function pandamium:triggers/mail/get_time_phrase
# stage dialog
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog set value {type:"minecraft:notice",title:"Mail",external_title:"Mail",body:[],pause:false,after_action:"none",action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger mail set -49"}},columns:2}
# done button returns to the list the user came from
execute if data storage pandamium.db.click_events:io selected.entry.data{return_type:"inbox"} run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger mail set -51"}}
execute if data storage pandamium.db.click_events:io selected.entry.data{return_type:"outbox"} run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger mail set -52"}}
execute if data storage pandamium.db.click_events:io selected.entry.data{return_type:"drafts"} run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger mail set -53"}}
execute if data storage pandamium.db.click_events:io selected.entry.data{return_type:"news_feed_inbox"} run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger mail set -54"}}
execute if data storage pandamium.db.click_events:io selected.entry.data{return_type:"staff_inbox"} run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger mail set -55"}}
execute if data storage pandamium.db.click_events:io selected.entry.data{return_type:"server_outbox"} run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger mail set -56"}}
execute if data storage pandamium.db.mail:io selected.entry.data.title run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:""},{text:"Title: ",color:"gray"},{storage:"pandamium:temp",nbt:"entry_info.data.title",interpret:true}],width:400}
execute if data storage pandamium.db.mail:io selected.entry.data.message run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:""},{text:"Message:\n",color:"gray"},{storage:"pandamium.db.mail:io",nbt:"selected.entry.data.message",interpret:true}],width:400}
execute if data storage pandamium.db.mail:io selected.entry{receiver_type:"news_feed"} run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:"Posted ",color:"gray"},{storage:"pandamium:temp",nbt:"time_phrase",interpret:true}],width:400}
execute unless data storage pandamium.db.mail:io selected.entry{receiver_type:"news_feed"} run data modify storage pandamium:temp from_line set value {type:"minecraft:plain_message",contents:[{text:"From: ",color:"gray"}],width:400}
execute unless data storage pandamium.db.mail:io selected.entry{receiver_type:"news_feed"} run data modify storage pandamium:temp from_line.contents append value {text:"",color:"aqua",extra:[]}
execute unless data storage pandamium.db.mail:io selected.entry{receiver_type:"news_feed"} run data modify storage pandamium:temp from_line.contents[-1].extra append from storage pandamium:temp sender_display_name
execute unless data storage pandamium.db.mail:io selected.entry{receiver_type:"news_feed"} run data modify storage pandamium:temp from_line.contents append value {text:" ",color:"white"}
execute unless data storage pandamium.db.mail:io selected.entry{receiver_type:"news_feed"} run data modify storage pandamium:temp from_line.contents append value {text:"[⌚]",color:"dark_gray",hover_event:{action:"show_text",value:[{text:"Sent "},{storage:"pandamium:temp",nbt:"time_phrase",interpret:true}]}}
execute unless data storage pandamium.db.mail:io selected.entry{receiver_type:"news_feed"} run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append from storage pandamium:temp from_line
execute unless data storage pandamium.db.mail:io selected.entry{receiver_type:"news_feed"} unless data storage pandamium:temp {receiver_display_name:{text:"You"}} run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:"To: ",color:"gray"},{text:"",color:"aqua",extra:[{storage:"pandamium:temp",nbt:"receiver_display_name",interpret:true}]}],width:400}
# Attachments are filtered by the same privacy, claimed-item, and permission rules as chat.
execute store success score <has_attached_items> variable if data storage pandamium.db.mail:io selected.entry.data.items[0]
execute if score <has_attached_items> variable matches 1 run data modify storage pandamium:temp attached_items set from storage pandamium.db.mail:io selected.entry.data.items
execute if score <has_attached_items> variable matches 1 run data modify storage pandamium:temp attached_items[].__taken__ set value 0b
execute if score <has_attached_items> variable matches 1 if data storage pandamium:temp attached_items[{taken:1b}] run data modify storage pandamium:temp attached_items[{taken:1b}].__taken__ set value 1b
execute if score <has_attached_items> variable matches 1 run data modify storage pandamium:temp attached_items[].__viewable__ set value 1b
execute if score <has_attached_items> variable matches 1 if data storage pandamium:temp attached_items[{private:{}}] run data modify storage pandamium:temp attached_items[{private:{}}].__viewable__ set value 0b
execute if score <has_attached_items> variable matches 1 store result storage pandamium:templates macro.id.id int 1 run scoreboard players get @s id
execute if score <has_attached_items> variable matches 1 run function pandamium:triggers/mail/print_received_mail_menu/set_viewable_attachments with storage pandamium:templates macro.id
scoreboard players set <has_viewable_attached_items> variable 0
execute if score <has_attached_items> variable matches 1 if data storage pandamium:temp attached_items[{__viewable__:1b}] run scoreboard players set <has_viewable_attached_items> variable 1
execute if score <has_viewable_attached_items> variable matches 1 run function pandamium:triggers/mail/print_received_mail_menu/resolve_attachment_names/main
scoreboard players set <has_available_attached_items> variable 0
execute if score <has_attached_items> variable matches 1 if data storage pandamium:temp attached_items[{__viewable__:1b,__taken__:0b}] run scoreboard players set <has_available_attached_items> variable 1
execute if score <has_available_attached_items> variable matches 1 run function pandamium:triggers/mail/dialog/build_open/take_action
execute if score <has_viewable_attached_items> variable matches 1 run function pandamium:triggers/mail/dialog/build_open/attachments
execute store success score <mail_is_ephemeral> variable if data storage pandamium.db.mail:io selected.entry{ephemeral:1b}
execute if score <mail_is_ephemeral> variable matches 1 if score <has_available_attached_items> variable matches 0 run function pandamium:triggers/mail/dialog/build_open/delete_action
execute if data storage pandamium.db.mail:io selected.entry.sender{type:"player"} run function pandamium:triggers/mail/dialog/build_open/set_reply
# dialogs cannot resolve storage/score components — flatten dynamic text into literal strings
# (title, message, sender name, sent time, attachment names); each plain_message wrapper's
# contents is resolved individually (resolve only recurses text-component fields)
scoreboard players set <resolve_body.loop> variable 0
execute store result storage pandamium:templates macro.mail__open.id int 1 run scoreboard players get <resolve_body.loop> variable
execute if data storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[0] run function pandamium:triggers/mail/dialog/build_open/resolve_body/loop with storage pandamium:templates macro.mail__open
function pandamium:utils/show_dialog with storage pandamium:local functions."pandamium:triggers/mail/*"
