# Adds a clickable username component that adds that player directly.
# Arguments: search, username
$function pandamium:triggers/warp/players/create_click_event {action:"add",search:"$(search)",username:"$(username)",label:"$(username)",name:"$(username)"}
data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.body[-1].contents append from storage pandamium:temp warp_players_click_component
