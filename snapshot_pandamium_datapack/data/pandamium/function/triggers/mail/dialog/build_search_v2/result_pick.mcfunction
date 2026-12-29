# A search result (set_receiver_v2 with username, no id) was clicked: resolve the username
# to a player id via the players database, patch it into the click event entry, then
# fall through to set_receiver_v2.
$function pandamium:utils/database/players/load/from_lowercase_username {lowercase_username:"$(username)"}
execute unless data storage pandamium.db.players:io selected.entry if score @s font.dialog_active matches 1 run return run function pandamium:triggers/mail/dialog/show_error {message:"That player is not registered!",return_score:-50}
execute unless data storage pandamium.db.players:io selected.entry run return run tellraw @s [{text:"[Mail]",color:"dark_red"},{text:" That player is not registered!",color:"red"}]
execute store result storage pandamium.db.click_events:io selected.entry.data.id int 1 run data get storage pandamium.db.players:io selected.entry.id
data remove storage pandamium.db.click_events:io selected.entry.data.username
function pandamium:triggers/mail/click_events/set_receiver_v2
