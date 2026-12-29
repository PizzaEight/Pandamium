# Search players dialog — mirrors triggers/warp/players (Add Players): textbox input + clickable results.
scoreboard players set @s font.dialog_active 1
scoreboard players reset @s mail
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog set value {type:"minecraft:multi_action",title:"Search Players",external_title:"Search Players",body:[{type:"minecraft:plain_message",contents:[{text:"Type a player name, then click Search."}],width:400}],pause:false,after_action:"none",exit_action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger mail set -49"}},columns:2,inputs:[{type:"minecraft:text",key:"search",label:"Player name",width:350,max_length:32}],actions:[{label:"[Search]",tooltip:"Search for players matching the typed name",action:{type:"minecraft:dynamic/custom",id:"pandamium:run_function",additions:{command:"pandamium:triggers/mail/dialog/build_search"}}}]}
$data modify storage pandamium:templates macro.search.search set value "$(search)"
execute store result storage pandamium:templates macro.id.id int 1 run scoreboard players get @s id
function pandamium:triggers/mail/expire_mail_click_events with storage pandamium:templates macro.id
function pandamium:impl/usernames_map/search_name/main with storage pandamium:templates macro.search
execute if score <results> variable matches 0 run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:"No players found",color:"gray",italic:true}],width:400}
execute if score <results> variable matches 1.. run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:"Matching players: ",color:"green"}],width:400}
scoreboard players set <search.loop> variable 0
execute if score <search.loop> variable matches ..9 if score <results> variable matches 1.. if data storage pandamium:temp results[0] run function pandamium:triggers/mail/dialog/build_search/loop
execute if score <search.loop> variable matches 10 run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append value {text:" …type more letters",color:"gray",italic:true}
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:"[Back to Compose]",color:"gray",click_event:{action:"run_command",command:"trigger mail set -5"}}],width:400}
function pandamium:utils/show_dialog with storage pandamium:local functions."pandamium:triggers/mail/*"
