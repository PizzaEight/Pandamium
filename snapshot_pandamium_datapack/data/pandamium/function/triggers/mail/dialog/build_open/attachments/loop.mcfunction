# Appends one visible attachment name; names were already resolved and permission-filtered.
$execute unless data storage pandamium:temp attached_items[$(index)] run return fail
data modify storage pandamium:temp attachment_line.contents append value {text:"\n• ",color:"gray"}
data modify storage pandamium:temp attachment_name_component set value {text:"",extra:[]}
$data modify storage pandamium:temp attachment_name_component.extra append from storage pandamium:temp attached_items[$(index)].name
execute if score <has_available_attached_items> variable matches 0 run data modify storage pandamium:temp attachment_name_component merge value {strikethrough:true}
data modify storage pandamium:temp attachment_line.contents append from storage pandamium:temp attachment_name_component
scoreboard players add <dialog_attachment_index> variable 1
execute store result storage pandamium:templates macro.mail_attachment.index int 1 run scoreboard players get <dialog_attachment_index> variable
function pandamium:triggers/mail/dialog/build_open/attachments/loop with storage pandamium:templates macro.mail_attachment
