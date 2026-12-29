# Adds a matching database character as a white clickable key.
# Arguments: search, character, display
$function pandamium:triggers/mail/dialog/build_search_v2/create_click_event {mail_action_type:"search_players_v2",action:"search",search:"$(search)$(character)",label:"[$(display)]",username:"",name:""}
data modify storage pandamium:temp warp_players_click_component.color set value "white"
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append from storage pandamium:temp warp_players_click_component
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append value {text:" "}
