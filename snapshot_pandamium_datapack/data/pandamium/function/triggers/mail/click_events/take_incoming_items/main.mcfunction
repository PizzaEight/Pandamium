# load mail
execute store result score <mail_id> variable store result storage pandamium:local functions."pandamium:triggers/mail/click_events/take_incoming_items/main".mail_id int 1 run data get storage pandamium.db.click_events:io selected.entry.data.mail_id
function pandamium:utils/database/mail/load/from_mail_id with storage pandamium:local functions."pandamium:triggers/mail/click_events/take_incoming_items/main"
scoreboard players set <mail_open_return_score> variable -4000000
scoreboard players operation <mail_open_return_score> variable -= <mail_id> variable
execute if score @s font.dialog_active matches 1 store result storage pandamium:templates macro.mail_error.return_score int 1 run scoreboard players get <mail_open_return_score> variable
execute unless data storage pandamium.db.mail:io selected.entry.data.items[0] if score @s font.dialog_active matches 1 run data modify storage pandamium:templates macro.mail_error.message set value "There are no items attached to this mail!"
execute unless data storage pandamium.db.mail:io selected.entry.data.items[0] if score @s font.dialog_active matches 1 run return run function pandamium:triggers/mail/dialog/show_error with storage pandamium:templates macro.mail_error
execute unless data storage pandamium.db.mail:io selected.entry.data.items[0] run return run tellraw @s [{text:"[Mail]",color:"dark_red"},{text:" There are no items attached to this mail!",color:"red"}]
execute if predicate pandamium:player/is_jailed if score @s font.dialog_active matches 1 run data modify storage pandamium:templates macro.mail_error.message set value "You may not take items from mail whilst you are jailed!"
execute if predicate pandamium:player/is_jailed if score @s font.dialog_active matches 1 run return run function pandamium:triggers/mail/dialog/show_error with storage pandamium:templates macro.mail_error
execute if predicate pandamium:player/is_jailed run return run tellraw @s [{text:"[Mail]",color:"dark_red"},{text:" You may not take items from mail whilst you are jailed!",color:"red"}]
execute if predicate pandamium:player/is_hidden if score @s font.dialog_active matches 1 run data modify storage pandamium:templates macro.mail_error.message set value "You may not take items from mail whilst you are hidden!"
execute if predicate pandamium:player/is_hidden if score @s font.dialog_active matches 1 run return run function pandamium:triggers/mail/dialog/show_error with storage pandamium:templates macro.mail_error
execute if predicate pandamium:player/is_hidden run return run tellraw @s [{text:"[Mail]",color:"dark_red"},{text:" You may not take items from mail whilst you are hidden!",color:"red"}]
execute if entity @s[gamemode=spectator] if score @s font.dialog_active matches 1 run data modify storage pandamium:templates macro.mail_error.message set value "You may not take items from mail whilst you are in spectator mode!"
execute if entity @s[gamemode=spectator] if score @s font.dialog_active matches 1 run return run function pandamium:triggers/mail/dialog/show_error with storage pandamium:templates macro.mail_error
execute if entity @s[gamemode=spectator] run return run tellraw @s [{text:"[Mail]",color:"dark_red"},{text:" You may not take items from mail whilst you are in spectator mode!",color:"red"}]
execute if data storage pandamium.db.mail:io selected.entry{receiver_type:"staff"} unless predicate pandamium:player/min_staff_perms/moderator if score @s font.dialog_active matches 1 run data modify storage pandamium:templates macro.mail_error.message set value "Only moderators and up may claim attached items from the staff mailbox!"
execute if data storage pandamium.db.mail:io selected.entry{receiver_type:"staff"} unless predicate pandamium:player/min_staff_perms/moderator if score @s font.dialog_active matches 1 run return run function pandamium:triggers/mail/dialog/show_error with storage pandamium:templates macro.mail_error
execute if data storage pandamium.db.mail:io selected.entry{receiver_type:"staff"} unless predicate pandamium:player/min_staff_perms/moderator run return run tellraw @s [{text:"[Mail]",color:"dark_red"},{text:" Only moderators and up may claim attached items from the staff mailbox!",color:"red"}]
execute store result storage pandamium:local functions."pandamium:triggers/mail/click_events/take_incoming_items/main".id int 1 run scoreboard players get @s id
function pandamium:triggers/mail/click_events/take_incoming_items/count_available_items with storage pandamium:local functions."pandamium:triggers/mail/click_events/take_incoming_items/main"
function pandamium:utils/count_filled_inventory_slots
execute if score <empty_inventory_slots> variable < <available_items> variable if score @s font.dialog_active matches 1 run data modify storage pandamium:templates macro.mail_error.message set value "You do not have enough space in your inventory to take all of the attached items from this mail!"
execute if score <empty_inventory_slots> variable < <available_items> variable if score @s font.dialog_active matches 1 run return run function pandamium:triggers/mail/dialog/show_error with storage pandamium:templates macro.mail_error
execute if score <empty_inventory_slots> variable < <available_items> variable run return run tellraw @s [{text:"[Mail]",color:"dark_red"},{text:" You do not have enough space in your inventory to take all of the attached items from this mail!",color:"red"}]
function pandamium:triggers/mail/expire_mail_click_events with storage pandamium:local functions."pandamium:triggers/mail/click_events/take_incoming_items/main"
execute store success score <receiver_type_is_player> variable unless data storage pandamium.db.mail:io selected.entry.receiver_type
execute if score <receiver_type_is_player> variable matches 0 store success score <receiver_type_is_player> variable if data storage pandamium.db.mail:io selected.entry{receiver_type:"player"}
execute if score <receiver_type_is_player> variable matches 1 run function pandamium:triggers/mail/click_events/take_incoming_items/update_cached_mail with storage pandamium:local functions."pandamium:triggers/mail/click_events/take_incoming_items/main"
execute if data storage pandamium.db.mail:io selected.entry{receiver_type:"staff"} run function pandamium:triggers/mail/click_events/take_incoming_items/update_staff_inbox_flags with storage pandamium:local functions."pandamium:triggers/mail/click_events/take_incoming_items/main"
# give items
execute if data storage pandamium.db.mail:io selected.entry.data.items[0] run data modify storage pandamium.db.mail:io selected.entry.data.items[].__taken__ set value 0b
execute if data storage pandamium.db.mail:io selected.entry.data.items[{taken:1b}] run data modify storage pandamium.db.mail:io selected.entry.data.items[{taken:1b}].__taken__ set value 1b
scoreboard players set <missing_stored_item_reported> variable 0
execute if data storage pandamium.db.mail:io selected.entry.data.items[{__taken__:0b}] run function pandamium:triggers/mail/click_events/take_incoming_items/give_items
execute unless data storage pandamium.db.mail:io selected.entry.data.items[{__taken__:0b}] run data modify storage pandamium.db.mail:io selected.entry{ephemeral:1b}.data.completed_ephemeral set value 1b
data remove storage pandamium.db.mail:io selected.entry.data.items[].__taken__
execute store success score <mail_is_ephemeral> variable if data storage pandamium.db.mail:io selected.entry{ephemeral:1b}
execute if score <mail_is_ephemeral> variable matches 0 unless score @s font.dialog_active matches 1 run function pandamium:triggers/mail/print_received_mail_menu/main
execute if score <mail_is_ephemeral> variable matches 1 unless score @s font.dialog_active matches 1 run tellraw @s [{text:"[Mail]",color:"dark_green"},{text:" Taken attachments from mail! Ephemeral mail was removed from your inbox.",color:"green"}]
execute if score <mail_is_ephemeral> variable matches 1 run function pandamium:utils/database/players/load/self
execute if score <mail_is_ephemeral> variable matches 1 run function pandamium:triggers/mail/remove_mail_from_inbox_of_selected_player with storage pandamium.db.mail:io selected.entry
execute if score <mail_is_ephemeral> variable matches 1 run function pandamium:utils/database/players/save
function pandamium:utils/database/mail/save
execute if score @s font.dialog_active matches 1 if score <mail_is_ephemeral> variable matches 0 run scoreboard players set @s mail -2000000
execute if score @s font.dialog_active matches 1 if score <mail_is_ephemeral> variable matches 0 run scoreboard players operation @s mail -= <mail_id> variable
execute if score @s font.dialog_active matches 1 if score <mail_is_ephemeral> variable matches 0 store result storage pandamium:templates macro.mail__open.id int 1 run scoreboard players get @s id
execute if score @s font.dialog_active matches 1 if score <mail_is_ephemeral> variable matches 0 run return run function pandamium:triggers/mail/dialog/build_open with storage pandamium:templates macro.mail__open
execute if score @s font.dialog_active matches 1 if score <mail_is_ephemeral> variable matches 1 run return run function pandamium:triggers/mail/dialog/build_open_action_result {message:"Taken attachments from mail! Ephemeral mail was removed from your inbox."}
