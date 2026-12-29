# Appends the chat menu's attachment count and item names. Storage refs are resolved
# before the dialog is shown.
data modify storage pandamium:temp dialog_attachment_names set value [{text:""}]
data modify storage pandamium:temp dialog_attachment_names append from storage pandamium.db.mail:io selected.entry.data.items[].name
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:"Attachments (",color:"gray"},{score:{name:"<attachment_slots_filled>",objective:"variable"},color:"gray"},{text:"/5):",color:"gray"},{text:"",color:"white",extra:[{storage:"pandamium:temp",nbt:"dialog_attachment_names[]",interpret:true,separator:{text:"\n• ",color:"gray"}}]}],width:400}
