# Builds the received mail's attachment row with resolved item names. The chat text
# component uses a filtered NBT path here, but the data command parser rejects that path
# inside a dynamically built dialog component, so append the already-resolved names by index.
data modify storage pandamium:temp attachment_line set value {type:"minecraft:plain_message",contents:[{text:""},{text:"Attachments: ",color:"gray"}],width:400}
execute if score <has_available_attached_items> variable matches 0 run data modify storage pandamium:temp attachment_line.contents[1].text set value "Attachments:"
execute if score <has_available_attached_items> variable matches 1 run data modify storage pandamium:temp attachment_line.contents append from storage pandamium:temp take_component
scoreboard players set <dialog_attachment_index> variable 0
execute store result storage pandamium:templates macro.mail_attachment.index int 1 run scoreboard players get <dialog_attachment_index> variable
execute if data storage pandamium:temp attached_items[0] run function pandamium:triggers/mail/dialog/build_open/attachments/loop with storage pandamium:templates macro.mail_attachment
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append from storage pandamium:temp attachment_line
