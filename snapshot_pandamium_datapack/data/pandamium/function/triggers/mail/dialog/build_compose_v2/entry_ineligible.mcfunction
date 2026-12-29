# Mirrors the chat menu's disabled row for online players without a mail database ID.
data modify storage do:io input set value {selector:"@s"}
function do:text/resolve
data modify storage pandamium:temp player_display_name set from storage do:io output
function pandamium:utils/get/username
data modify storage pandamium:temp mail_button set value {text:"[✉+]",color:"gray",hover_event:{action:"show_text",value:{text:"You cannot send mail to this\nplayer.",color:"gray"}}}
data modify storage pandamium:temp player_component set value {text:" ",color:"white",extra:[]}
data modify storage pandamium:temp player_component.extra append from storage pandamium:temp mail_button
data modify storage pandamium:temp player_component.extra append value {text:" "}
data modify storage pandamium:temp player_component.extra append from storage pandamium:temp player_display_name
data modify storage pandamium:temp player_component.extra append value {text:" --- ",color:"white"}
$data modify storage pandamium:temp player_component.extra append value {text:"$(id)",color:"green",bold:true}
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[],width:400}
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append from storage pandamium:temp player_component
