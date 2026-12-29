# Renders a non-clickable gray row for the dialog owner (yourself) in the Send Mail
# player list — mirrors the chat menu which shows yourself but refuses to mail to self.
# Runs as the listed player (already executed as self via as_player).
data modify storage do:io input set value {selector:"@s"}
function do:text/resolve
data modify storage pandamium:temp display_name set from storage do:io output
data modify storage pandamium:temp mail_button set value {text:"[✉+]",color:"gray",hover_event:{action:"show_text",value:{text:"You cannot send mail to\nyourself.",color:"gray"}}}
data modify storage pandamium:temp player_component set value {text:" ",color:"white",extra:[]}
data modify storage pandamium:temp player_component.extra append from storage pandamium:temp mail_button
data modify storage pandamium:temp player_component.extra append value {text:" "}
data modify storage pandamium:temp player_component.extra append from storage pandamium:temp display_name
data modify storage pandamium:temp player_component.extra append value {text:" --- ",color:"white"}
$data modify storage pandamium:temp player_component.extra append value {text:"$(id)",color:"green",bold:true}
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:""}],width:400}
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append from storage pandamium:temp player_component
