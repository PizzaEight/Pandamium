# load mail
execute store result score <mail_id> variable store result storage pandamium:templates macro.mail_id.mail_id int 1 run data get storage pandamium.db.click_events:io selected.entry.data.mail_id
function pandamium:utils/database/mail/load/from_mail_id with storage pandamium:templates macro.mail_id
execute unless data storage pandamium.db.mail:io selected.entry.data.items[0] if score @s font.dialog_active matches 1 run return run function pandamium:triggers/mail/dialog/show_error {message:"You have not attached any items to this mail!",return_score:-22}
execute unless data storage pandamium.db.mail:io selected.entry.data.items[0] run return run tellraw @s [{text:"[Mail]",color:"dark_red"},{text:" You have not attached any items to this mail!",color:"red"}]
execute store result score <attached_items> variable run data get storage pandamium.db.mail:io selected.entry.data.items
function pandamium:utils/count_filled_inventory_slots
execute if score <empty_inventory_slots> variable < <attached_items> variable if score @s font.dialog_active matches 1 run return run function pandamium:triggers/mail/dialog/show_error {message:"You do not have enough space in your inventory to remove the items from this mail!",return_score:-22}
execute if score <empty_inventory_slots> variable < <attached_items> variable run return run tellraw @s [{text:"[Mail]",color:"dark_red"},{text:" You do not have enough space in your inventory to remove the items from this mail!",color:"red"}]
# give items
function pandamium:triggers/mail/click_events/remove_all_items/give_items
data remove storage pandamium.db.mail:io selected.entry.data.items
#
execute store result storage pandamium:templates macro.id.id int 1 run scoreboard players get @s id
function pandamium:triggers/mail/expire_mail_click_events with storage pandamium:templates macro.id
execute if score @s font.dialog_active matches 1 run function pandamium:triggers/mail/dialog/build_prepare_v2
execute unless score @s font.dialog_active matches 1 run function pandamium:triggers/mail/print_preparation_menu
function pandamium:utils/database/mail/save
