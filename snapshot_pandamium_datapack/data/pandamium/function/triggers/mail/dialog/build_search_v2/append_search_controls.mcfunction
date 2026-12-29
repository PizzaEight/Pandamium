# Adds Backspace and Clear controls for a non-empty keyboard search.
# Arguments: search
$function pandamium:triggers/mail/dialog/build_search_v2/create_click_event {mail_action_type:"search_players_v2",action:"delete",search:"$(search)",label:"\n\n[Back]",username:"",name:""}
data modify storage pandamium:temp warp_players_click_component.color set value "red"
data modify storage pandamium:temp warp_players_click_component.hover_event.value set value {text:"Click to delete one character from your search",color:"white"}
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append from storage pandamium:temp warp_players_click_component
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append value {text:" "}
function pandamium:triggers/mail/dialog/build_search_v2/create_click_event {mail_action_type:"search_players_v2",action:"clear",search:"",label:"[Clear]",username:"",name:""}
data modify storage pandamium:temp warp_players_click_component.color set value "dark_red"
data modify storage pandamium:temp warp_players_click_component.hover_event.value set value {text:"Click to delete all characters from your search",color:"white"}
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append from storage pandamium:temp warp_players_click_component
