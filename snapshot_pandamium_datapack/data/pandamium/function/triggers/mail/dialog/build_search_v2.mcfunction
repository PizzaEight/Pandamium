# Search Players dialog with the same clickable keyboard flow as chat and warp/players.
# Arguments (macro): search
scoreboard players set @s font.dialog_active 1
scoreboard players reset @s mail
# Search the usernames database for the current prefix
$data modify storage pandamium:templates macro.search.search set value "$(search)"
execute store result score <mail.search_length> variable run data get storage pandamium:templates macro.search.search
# Expire old click events
execute store result storage pandamium:templates macro.id.id int 1 run scoreboard players get @s id
function pandamium:triggers/mail/expire_mail_click_events with storage pandamium:templates macro.id
function pandamium:impl/usernames_map/search_name/main with storage pandamium:templates macro.search
# Stage the dialog with the same structure as warp/players' clickable keyboard.
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog set value {type:"minecraft:notice",title:"Search Players",external_title:"Search Players",body:[{type:"minecraft:plain_message",contents:[{text:"Click letters to search a player",color:"gray"}],width:400}],pause:false,after_action:"none",action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger mail set -50"}}}
$execute if score <mail.search_length> variable matches 1.. run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:"Typed so far: ",color:"aqua"},{text:"$(search)",color:"white"}],width:400}
# Match the chat keyboard's section heading.
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:"Keyboard:",color:"aqua",bold:true},{text:" (Mail)",color:"aqua",insertion:"mail"}],width:400}
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:""}],width:400}
# keyboard rows: white clickable keys for available characters, gray inert keys otherwise
$execute if data storage pandamium:temp {next_characters:["a"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key {search:"$(search)",character:"a",display:"A",username:"",name:""}
execute unless data storage pandamium:temp {next_characters:["a"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key_inactive {display:"A"}
$execute if data storage pandamium:temp {next_characters:["b"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key {search:"$(search)",character:"b",display:"B",username:"",name:""}
execute unless data storage pandamium:temp {next_characters:["b"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key_inactive {display:"B"}
$execute if data storage pandamium:temp {next_characters:["c"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key {search:"$(search)",character:"c",display:"C",username:"",name:""}
execute unless data storage pandamium:temp {next_characters:["c"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key_inactive {display:"C"}
$execute if data storage pandamium:temp {next_characters:["d"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key {search:"$(search)",character:"d",display:"D",username:"",name:""}
execute unless data storage pandamium:temp {next_characters:["d"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key_inactive {display:"D"}
$execute if data storage pandamium:temp {next_characters:["e"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key {search:"$(search)",character:"e",display:"E",username:"",name:""}
execute unless data storage pandamium:temp {next_characters:["e"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key_inactive {display:"E"}
$execute if data storage pandamium:temp {next_characters:["f"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key {search:"$(search)",character:"f",display:"F",username:"",name:""}
execute unless data storage pandamium:temp {next_characters:["f"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key_inactive {display:"F"}
$execute if data storage pandamium:temp {next_characters:["g"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key {search:"$(search)",character:"g",display:"G",username:"",name:""}
execute unless data storage pandamium:temp {next_characters:["g"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key_inactive {display:"G"}
$execute if data storage pandamium:temp {next_characters:["h"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key {search:"$(search)",character:"h",display:"H",username:"",name:""}
execute unless data storage pandamium:temp {next_characters:["h"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key_inactive {display:"H"}
$execute if data storage pandamium:temp {next_characters:["i"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key {search:"$(search)",character:"i",display:"I",username:"",name:""}
execute unless data storage pandamium:temp {next_characters:["i"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key_inactive {display:"I"}
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:""}],width:400}
$execute if data storage pandamium:temp {next_characters:["j"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key {search:"$(search)",character:"j",display:"J",username:"",name:""}
execute unless data storage pandamium:temp {next_characters:["j"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key_inactive {display:"J"}
$execute if data storage pandamium:temp {next_characters:["k"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key {search:"$(search)",character:"k",display:"K",username:"",name:""}
execute unless data storage pandamium:temp {next_characters:["k"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key_inactive {display:"K"}
$execute if data storage pandamium:temp {next_characters:["l"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key {search:"$(search)",character:"l",display:"L",username:"",name:""}
execute unless data storage pandamium:temp {next_characters:["l"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key_inactive {display:"L"}
$execute if data storage pandamium:temp {next_characters:["m"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key {search:"$(search)",character:"m",display:"M",username:"",name:""}
execute unless data storage pandamium:temp {next_characters:["m"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key_inactive {display:"M"}
$execute if data storage pandamium:temp {next_characters:["n"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key {search:"$(search)",character:"n",display:"N",username:"",name:""}
execute unless data storage pandamium:temp {next_characters:["n"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key_inactive {display:"N"}
$execute if data storage pandamium:temp {next_characters:["o"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key {search:"$(search)",character:"o",display:"O",username:"",name:""}
execute unless data storage pandamium:temp {next_characters:["o"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key_inactive {display:"O"}
$execute if data storage pandamium:temp {next_characters:["p"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key {search:"$(search)",character:"p",display:"P",username:"",name:""}
execute unless data storage pandamium:temp {next_characters:["p"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key_inactive {display:"P"}
$execute if data storage pandamium:temp {next_characters:["q"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key {search:"$(search)",character:"q",display:"Q",username:"",name:""}
execute unless data storage pandamium:temp {next_characters:["q"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key_inactive {display:"Q"}
$execute if data storage pandamium:temp {next_characters:["r"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key {search:"$(search)",character:"r",display:"R",username:"",name:""}
execute unless data storage pandamium:temp {next_characters:["r"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key_inactive {display:"R"}
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:""}],width:400}
$execute if data storage pandamium:temp {next_characters:["s"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key {search:"$(search)",character:"s",display:"S",username:"",name:""}
execute unless data storage pandamium:temp {next_characters:["s"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key_inactive {display:"S"}
$execute if data storage pandamium:temp {next_characters:["t"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key {search:"$(search)",character:"t",display:"T",username:"",name:""}
execute unless data storage pandamium:temp {next_characters:["t"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key_inactive {display:"T"}
$execute if data storage pandamium:temp {next_characters:["u"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key {search:"$(search)",character:"u",display:"U",username:"",name:""}
execute unless data storage pandamium:temp {next_characters:["u"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key_inactive {display:"U"}
$execute if data storage pandamium:temp {next_characters:["v"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key {search:"$(search)",character:"v",display:"V",username:"",name:""}
execute unless data storage pandamium:temp {next_characters:["v"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key_inactive {display:"V"}
$execute if data storage pandamium:temp {next_characters:["w"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key {search:"$(search)",character:"w",display:"W",username:"",name:""}
execute unless data storage pandamium:temp {next_characters:["w"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key_inactive {display:"W"}
$execute if data storage pandamium:temp {next_characters:["x"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key {search:"$(search)",character:"x",display:"X",username:"",name:""}
execute unless data storage pandamium:temp {next_characters:["x"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key_inactive {display:"X"}
$execute if data storage pandamium:temp {next_characters:["y"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key {search:"$(search)",character:"y",display:"Y",username:"",name:""}
execute unless data storage pandamium:temp {next_characters:["y"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key_inactive {display:"Y"}
$execute if data storage pandamium:temp {next_characters:["z"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key {search:"$(search)",character:"z",display:"Z",username:"",name:""}
execute unless data storage pandamium:temp {next_characters:["z"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key_inactive {display:"Z"}
$execute if data storage pandamium:temp {next_characters:["_"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key {search:"$(search)",character:"_",display:"_",username:"",name:""}
execute unless data storage pandamium:temp {next_characters:["_"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key_inactive {display:"_"}
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:""}],width:400}
$execute if data storage pandamium:temp {next_characters:["0"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key {search:"$(search)",character:"0",display:"0",username:"",name:""}
execute unless data storage pandamium:temp {next_characters:["0"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key_inactive {display:"0"}
$execute if data storage pandamium:temp {next_characters:["1"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key {search:"$(search)",character:"1",display:"1",username:"",name:""}
execute unless data storage pandamium:temp {next_characters:["1"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key_inactive {display:"1"}
$execute if data storage pandamium:temp {next_characters:["2"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key {search:"$(search)",character:"2",display:"2",username:"",name:""}
execute unless data storage pandamium:temp {next_characters:["2"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key_inactive {display:"2"}
$execute if data storage pandamium:temp {next_characters:["3"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key {search:"$(search)",character:"3",display:"3",username:"",name:""}
execute unless data storage pandamium:temp {next_characters:["3"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key_inactive {display:"3"}
$execute if data storage pandamium:temp {next_characters:["4"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key {search:"$(search)",character:"4",display:"4",username:"",name:""}
execute unless data storage pandamium:temp {next_characters:["4"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key_inactive {display:"4"}
$execute if data storage pandamium:temp {next_characters:["5"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key {search:"$(search)",character:"5",display:"5",username:"",name:""}
execute unless data storage pandamium:temp {next_characters:["5"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key_inactive {display:"5"}
$execute if data storage pandamium:temp {next_characters:["6"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key {search:"$(search)",character:"6",display:"6",username:"",name:""}
execute unless data storage pandamium:temp {next_characters:["6"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key_inactive {display:"6"}
$execute if data storage pandamium:temp {next_characters:["7"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key {search:"$(search)",character:"7",display:"7",username:"",name:""}
execute unless data storage pandamium:temp {next_characters:["7"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key_inactive {display:"7"}
$execute if data storage pandamium:temp {next_characters:["8"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key {search:"$(search)",character:"8",display:"8",username:"",name:""}
execute unless data storage pandamium:temp {next_characters:["8"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key_inactive {display:"8"}
$execute if data storage pandamium:temp {next_characters:["9"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key {search:"$(search)",character:"9",display:"9",username:"",name:""}
execute unless data storage pandamium:temp {next_characters:["9"]} run function pandamium:triggers/mail/dialog/build_search_v2/append_key_inactive {display:"9"}
# Back / Clear controls when something is typed
execute if score <mail.search_length> variable matches 1.. run function pandamium:triggers/mail/dialog/build_search_v2/append_search_controls with storage pandamium:templates macro.search
# Live results: clickable usernames that set the receiver directly
execute if score <results> variable matches 0 run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:"Click a key to start searching for players",color:"green"}],width:400}
execute if score <results> variable matches 1.. store result storage pandamium:templates macro.search.result_count int 1 run scoreboard players get <results> variable
execute if score <results> variable matches 1.. run function pandamium:triggers/mail/dialog/build_search_v2/append_results_heading with storage pandamium:templates macro.search
scoreboard players set <mail.search_index> variable 0
execute if score <results> variable matches 1.. run function pandamium:triggers/mail/dialog/build_search_v2/append_results with storage pandamium:templates macro.search
execute if score <results> variable matches 11.. run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append value {text:" …type more letters",color:"gray",italic:true}
# Return to the recipient list, as the chat search page returns to Compose.
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:"[Back to Compose]",color:"gray",click_event:{action:"run_command",command:"trigger mail set -20"}}],width:400}
function pandamium:utils/show_dialog with storage pandamium:local functions."pandamium:triggers/mail/*"
