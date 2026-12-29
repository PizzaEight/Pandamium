# Appends attached item names to the attachments line (the last body entry at call time),
# one per line like the chat menu.
scoreboard players set <dialog_attachment_index> variable 0
execute store result storage pandamium:templates macro.mail_attachment.index int 1 run scoreboard players get <dialog_attachment_index> variable
execute if data storage pandamium.db.mail:io selected.entry.data.items[0] run function pandamium:triggers/mail/dialog/build_draft/attachments/loop with storage pandamium:templates macro.mail_attachment
