# Mailbox list dialog — mirrors triggers/mail/print_inbox_outbox_menu (chat) but as a dialog.
# Each entry is plain text in the body with a run_command click event (via a stored click event)
# that opens the mail. No Back buttons; the exit_action done button closes the dialog.
# Arguments: type, self
scoreboard players set @s font.dialog_active 1
scoreboard players reset @s mail
$data modify storage pandamium:temp type set value "$(type)"
scoreboard players reset <mail_list_type> variable
execute if data storage pandamium:temp {type:"inbox"} run scoreboard players set <mail_list_type> variable 0
execute if data storage pandamium:temp {type:"outbox"} run scoreboard players set <mail_list_type> variable 1
execute if data storage pandamium:temp {type:"server_outbox"} run scoreboard players set <mail_list_type> variable 2
execute if data storage pandamium:temp {type:"drafts"} run scoreboard players set <mail_list_type> variable 3
execute if data storage pandamium:temp {type:"news_feed_inbox"} run scoreboard players set <mail_list_type> variable 4
execute if data storage pandamium:temp {type:"staff_inbox"} run scoreboard players set <mail_list_type> variable 5
execute unless score <mail_list_type> variable matches 0.. run return fail
$scoreboard players set <self> variable $(self)
execute unless score <self> variable matches 0..1 run return fail
execute store result storage pandamium:templates macro.id.id int 1 run scoreboard players get @s id
execute store result storage pandamium:templates macro.mail__entry.id int 1 run scoreboard players get @s id
function pandamium:triggers/mail/expire_mail_click_events with storage pandamium:templates macro.id
execute if score <self> variable matches 1 if predicate pandamium:mail_list_type/inbox run function pandamium:utils/database/player_cache/load/self
execute if score <self> variable matches 1 if predicate pandamium:mail_list_type/outbox_or_drafts run function pandamium:utils/database/players/load/self
execute unless score @s mail_data.show_messageless matches 0..1 run scoreboard players set @s mail_data.show_messageless 0
# load mail ids
data remove storage pandamium:temp mail_ids
execute if predicate pandamium:mail_list_type/inbox if score <self> variable matches 0 run data modify storage pandamium:temp mail_ids set from storage pandamium.db.players:io selected.entry.data.mail.inbox
execute if predicate pandamium:mail_list_type/inbox if score <self> variable matches 1 run data modify storage pandamium:temp mail_ids set from storage pandamium.db.player_cache:io selected.entry.mail.inbox
execute if predicate pandamium:mail_list_type/outbox run data modify storage pandamium:temp mail_ids set from storage pandamium.db.players:io selected.entry.data.mail.outbox
execute if predicate pandamium:mail_list_type/server_outbox run data modify storage pandamium:temp mail_ids set from storage pandamium.db.mail:data server_outbox
execute if predicate pandamium:mail_list_type/drafts run data modify storage pandamium:temp mail_ids set from storage pandamium.db.players:io selected.entry.data.mail.drafts
execute if predicate pandamium:mail_list_type/news_feed_inbox run data modify storage pandamium:temp mail_ids set from storage pandamium.db.mail:data news_feed_inbox
execute if predicate pandamium:mail_list_type/staff_inbox run data modify storage pandamium:temp mail_ids set from storage pandamium.db.mail:data staff_inbox
# tab filters (inbox only)
execute unless score @s mail_data.inbox_tab matches 0..2 run scoreboard players set @s mail_data.inbox_tab 0
execute if predicate pandamium:mail_list_type/inbox if score <self> variable matches 1 if score @s mail_data.inbox_tab matches 1 run data remove storage pandamium:temp mail_ids[{unread:0b}]
execute if predicate pandamium:mail_list_type/inbox if score <self> variable matches 1 if score @s mail_data.inbox_tab matches 2 run data remove storage pandamium:temp mail_ids[{has_unclaimed_items:0b}]
execute if predicate pandamium:mail_list_type/inbox if score <self> variable matches 1 unless score @s mail_data.show_messageless matches 1 run data remove storage pandamium:temp mail_ids[{has_unclaimed_items:0b,has_message:0b}]
# pagination — show the latest 20 entries first, newest-to-oldest.
# Page 0 is the newest page; each next page moves 20 entries toward the oldest.
scoreboard players operation <mail.page> variable = @s mail_data.mail_page
execute unless score <mail.page> variable matches 0.. run scoreboard players set @s mail_data.mail_page 0
execute unless score @s mail_data.mail_page matches 0.. run scoreboard players set <mail.page> variable 0
# Count the list and reverse it to newest-to-oldest. count_entries/loop copies it while counting.
data modify storage pandamium:temp mail_ids_flipped set value []
# count total entries (shifts the list through count_entries; it restores it at the end)
scoreboard players set <mail.total> variable 0
scoreboard players set <mail.count_depth> variable 0
execute if data storage pandamium:temp mail_ids[0] run function pandamium:triggers/mail/dialog/build_list/count_entries/loop
# total pages = ceil(total/20)
scoreboard players operation <mail.pages> variable = <mail.total> variable
scoreboard players operation <mail.pages> variable /= #20 constant
scoreboard players operation <mail.remainder> variable = <mail.total> variable
scoreboard players operation <mail.remainder> variable %= #20 constant
execute if score <mail.remainder> variable matches 1.. run scoreboard players add <mail.pages> variable 1
execute if score <mail.pages> variable matches 0 run scoreboard players set <mail.pages> variable 1
# clamp page into range
execute if score <mail.page> variable >= <mail.pages> variable run scoreboard players operation <mail.page> variable = <mail.pages> variable
execute if score <mail.page> variable >= <mail.pages> variable run scoreboard players remove <mail.page> variable 1
scoreboard players operation @s mail_data.mail_page = <mail.page> variable
# List is now newest-to-oldest. Skip whole newer pages from the front, then show up to 20.
scoreboard players operation <mail.drop> variable = <mail.page> variable
scoreboard players operation <mail.drop> variable *= #20 constant
scoreboard players set <mail.skip> variable 0
execute if score <mail.drop> variable matches 1.. run function pandamium:triggers/mail/dialog/build_list/skip/loop
# Entries to show on this page: min(20, remaining after skipping newer pages).
scoreboard players operation <mail.page_count> variable = <mail.total> variable
scoreboard players operation <mail.page_count> variable -= <mail.drop> variable
execute if score <mail.page_count> variable matches 21.. run scoreboard players set <mail.page_count> variable 20
execute if score <mail.page_count> variable matches ..0 run scoreboard players set <mail.page_count> variable 0
# Hidden older entries: those beyond this page toward the oldest end.
scoreboard players operation <mail.hidden> variable = <mail.total> variable
scoreboard players operation <mail.hidden> variable -= <mail.drop> variable
scoreboard players remove <mail.hidden> variable 20
execute if score <mail.hidden> variable matches ..-1 run scoreboard players set <mail.hidden> variable 0
# stage dialog
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog set value {type:"minecraft:notice",title:"Mail",external_title:"Mail",body:[{type:"minecraft:plain_message",contents:[{text:"Mailbox",color:"aqua",bold:true,underlined:true}],width:400}],pause:false,after_action:"none",action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger mail set -49"}},columns:2}
execute if data storage pandamium:temp {type:"inbox"} run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[0].contents set value [{text:"Inbox:",color:"aqua",bold:true,underlined:true}]
execute if data storage pandamium:temp {type:"outbox"} run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[0].contents set value [{text:"Outbox:",color:"aqua",bold:true,underlined:true}]
execute if data storage pandamium:temp {type:"drafts"} run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[0].contents set value [{text:"Drafts:",color:"aqua",bold:true,underlined:true}]
execute if data storage pandamium:temp {type:"news_feed_inbox"} run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[0].contents set value [{text:"News Feed:",color:"aqua",bold:true,underlined:true}]
execute if data storage pandamium:temp {type:"staff_inbox"} run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[0].contents set value [{text:"The Staff Team's Inbox:",color:"aqua",bold:true,underlined:true}]
# Inbox tabs go at the top, before the entries.
execute if predicate pandamium:mail_list_type/inbox run function pandamium:triggers/mail/dialog/build_list/tabs
# empty mailbox
execute if predicate pandamium:mail_list_type/inbox unless data storage pandamium:temp mail_ids[0] run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:" Inbox is Empty ",color:"gray"}],width:400}
execute if predicate pandamium:mail_list_type/outbox unless data storage pandamium:temp mail_ids[0] run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:" Outbox is Empty ",color:"gray"}],width:400}
execute if predicate pandamium:mail_list_type/server_outbox unless data storage pandamium:temp mail_ids[0] run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:" Server Outbox is Empty ",color:"gray"}],width:400}
execute if predicate pandamium:mail_list_type/drafts unless data storage pandamium:temp mail_ids[0] run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:" Drafts is Empty ",color:"gray"}],width:400}
execute if predicate pandamium:mail_list_type/news_feed_inbox unless data storage pandamium:temp mail_ids[0] run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:" News Feed is Empty ",color:"gray"}],width:400}
execute if predicate pandamium:mail_list_type/staff_inbox unless data storage pandamium:temp mail_ids[0] run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:" The Staff Team's Inbox is Empty ",color:"gray"}],width:400}
# list entries (consume front, up to 20)
scoreboard players set <mail.loop> variable 0
execute if score <mail.loop> variable < <mail.page_count> variable if data storage pandamium:temp mail_ids[0] run function pandamium:triggers/mail/dialog/build_list/loop with storage pandamium:templates macro.mail__entry
# hidden older entries note (dialog text can't resolve score: components — resolve first)
execute if score <mail.hidden> variable matches 1.. run function pandamium:triggers/mail/dialog/build_list/hidden_note
execute if score <mail.hidden> variable matches 1.. run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append from storage pandamium:temp hidden_note_wrapper
# pagination: Previous / Next page buttons
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:" ",color:"white"}],width:400}
# Previous page button: score = -10000 - mail_page (page = -score - 10001)
scoreboard players operation <prev_score> variable = @s mail_data.mail_page
scoreboard players operation <prev_score> variable *= #-1 constant
scoreboard players remove <prev_score> variable 10000
# build the command as a STRING via macro substitution (an int breaks the dialog)
execute store result storage pandamium:templates macro.mail__page.score int 1 run scoreboard players get <prev_score> variable
function pandamium:triggers/mail/dialog/build_list/pages/cmd_score with storage pandamium:templates macro.mail__page
execute if score @s mail_data.mail_page matches 0 run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append value {text:"[Previous Page]",color:"gray",italic:false}
execute if score @s mail_data.mail_page matches 1.. run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append value {text:"[Previous Page]",color:"gold",bold:false,click_event:{action:"run_command",command:""}}
execute if score @s mail_data.mail_page matches 1.. run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents[-1].click_event.command set from storage pandamium:temp page_cmd
# Next page button: score = -10002 - mail_page. Disabled (gray, no click) on the last page.
scoreboard players operation <has_next> variable = <mail.pages> variable
scoreboard players operation <has_next> variable -= @s mail_data.mail_page
scoreboard players remove <has_next> variable 1
scoreboard players operation <next_score> variable = @s mail_data.mail_page
scoreboard players operation <next_score> variable *= #-1 constant
scoreboard players remove <next_score> variable 10002
# build the next command as a STRING via macro substitution
execute store result storage pandamium:templates macro.mail__page.score int 1 run scoreboard players get <next_score> variable
function pandamium:triggers/mail/dialog/build_list/pages/cmd_score with storage pandamium:templates macro.mail__page
execute unless score <has_next> variable matches 1.. run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append value {text:"   [Next Page]",color:"gray",italic:false}
execute if score <has_next> variable matches 1.. run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append value {text:"   [Next Page]",color:"gold",bold:false,click_event:{action:"run_command",command:""}}
execute if score <has_next> variable matches 1.. run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents[-1].click_event.command set from storage pandamium:temp page_cmd
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:"======================",color:"aqua"}],width:400}
function pandamium:utils/show_dialog with storage pandamium:local functions."pandamium:triggers/mail/*"
