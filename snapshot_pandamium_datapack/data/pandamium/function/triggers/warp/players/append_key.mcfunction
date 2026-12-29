# Adds a matching database character as a white clickable key.
# Arguments: search, character, display
$function pandamium:triggers/warp/players/create_click_event {action:"search",search:"$(search)$(character)",label:"[$(display)]",name:""}
data modify storage pandamium:temp warp_players_click_component.color set value "white"
data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.body[-1].contents append from storage pandamium:temp warp_players_click_component
data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.body[-1].contents append value {text:" "}
