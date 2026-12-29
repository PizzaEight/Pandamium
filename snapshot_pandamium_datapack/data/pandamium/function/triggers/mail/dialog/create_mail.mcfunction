# Dialog-only compose entry creation. Text is entered in the message editor, so a held Book and
# Quill is never parsed as the message. Other held items still become mail attachments.
execute store result score <mail_id> variable run function pandamium:utils/database/mail/load_new
execute store result storage pandamium:templates macro.id.id int 1 run scoreboard players get @s id
function pandamium:utils/database/mail/modify/add_sender_from_id with storage pandamium:templates macro.id
execute if score @s mail matches 1000201 run data modify storage pandamium.db.mail:io selected.entry.receiver_type set value "staff"
execute if score @s mail matches 2..999999 store result storage pandamium:templates macro.id.id int 1 run scoreboard players get @s mail
execute if score @s mail matches 2..999999 run function pandamium:utils/database/mail/modify/add_receiver_from_id with storage pandamium:templates macro.id
scoreboard players set <holding_book_and_quill> variable 0
execute if items entity @s weapon.mainhand *[writable_book_content~{pages:{size:{min:1}}}|written_book_content~{pages:{size:{min:1}}}] run scoreboard players set <holding_book_and_quill> variable 1
execute unless items entity @s weapon.mainhand * if items entity @s weapon.offhand *[writable_book_content~{pages:{size:{min:1}}}|written_book_content~{pages:{size:{min:1}}}] run scoreboard players set <holding_book_and_quill> variable 1
execute if score <holding_book_and_quill> variable matches 0 if items entity @s weapon.* * run function pandamium:triggers/mail/create_mail/set_data_from_other_item
scoreboard players operation @s mail_data.message_editor_mail_id = <mail_id> variable
scoreboard players set @s mail_data.message_editor_mode 0
scoreboard players set @s font.dialog_mode 0
scoreboard players set @s font.dialog_grad_pick 0
scoreboard players set @s font.color_target 0
scoreboard players reset @s font.gradient.left_colour
execute if score @s font.dialog_active matches 1 run function pandamium:triggers/mail/dialog/build_prepare_v2
function pandamium:utils/database/mail/save
