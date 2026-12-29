# Adds a clickable username component that adds that player directly.
# Arguments: search, username
$function pandamium:triggers/mail/dialog/build_search_v2/create_click_event {mail_action_type:"set_receiver_v2",action:"set_receiver",search:"$(search)",username:"$(username)",label:"$(username)",name:"$(username)"}
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append from storage pandamium:temp warp_players_click_component
