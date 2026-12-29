# Builds the Add Players keyboard, live database results, and remove buttons.
# Expects `warp_entry` in `pandamium:temp`.
$data modify storage pandamium:templates macro.search.search set value "$(search)"
execute store result score <warp.search_length> variable run data get storage pandamium:templates macro.search.search
execute store result storage pandamium:templates macro.id.id int 1 run scoreboard players get @s id
function pandamium:triggers/warp/players/expire_click_events with storage pandamium:templates macro.id
function pandamium:impl/usernames_map/search_name/main with storage pandamium:templates macro.search
data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog set value {type:"minecraft:multi_action",title:"Add Players",external_title:"Add Players",body:[{type:"minecraft:plain_message",contents:"Click letters to search a player",width:400}],pause:false,after_action:"none",exit_action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger warp set -2"}},columns:1,actions:[]}
$execute if score <warp.search_length> variable matches 1.. run data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:"Typed so far: ",color:"aqua"},{text:"$(search)",color:"white"}],width:400}
data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:""}],width:400}
$execute if data storage pandamium:temp {next_characters:["a"]} run function pandamium:triggers/warp/players/append_key {search:"$(search)",character:"a",display:"A"}
execute unless data storage pandamium:temp {next_characters:["a"]} run function pandamium:triggers/warp/players/append_key_inactive {display:"A"}
$execute if data storage pandamium:temp {next_characters:["b"]} run function pandamium:triggers/warp/players/append_key {search:"$(search)",character:"b",display:"B"}
execute unless data storage pandamium:temp {next_characters:["b"]} run function pandamium:triggers/warp/players/append_key_inactive {display:"B"}
$execute if data storage pandamium:temp {next_characters:["c"]} run function pandamium:triggers/warp/players/append_key {search:"$(search)",character:"c",display:"C"}
execute unless data storage pandamium:temp {next_characters:["c"]} run function pandamium:triggers/warp/players/append_key_inactive {display:"C"}
$execute if data storage pandamium:temp {next_characters:["d"]} run function pandamium:triggers/warp/players/append_key {search:"$(search)",character:"d",display:"D"}
execute unless data storage pandamium:temp {next_characters:["d"]} run function pandamium:triggers/warp/players/append_key_inactive {display:"D"}
$execute if data storage pandamium:temp {next_characters:["e"]} run function pandamium:triggers/warp/players/append_key {search:"$(search)",character:"e",display:"E"}
execute unless data storage pandamium:temp {next_characters:["e"]} run function pandamium:triggers/warp/players/append_key_inactive {display:"E"}
$execute if data storage pandamium:temp {next_characters:["f"]} run function pandamium:triggers/warp/players/append_key {search:"$(search)",character:"f",display:"F"}
execute unless data storage pandamium:temp {next_characters:["f"]} run function pandamium:triggers/warp/players/append_key_inactive {display:"F"}
$execute if data storage pandamium:temp {next_characters:["g"]} run function pandamium:triggers/warp/players/append_key {search:"$(search)",character:"g",display:"G"}
execute unless data storage pandamium:temp {next_characters:["g"]} run function pandamium:triggers/warp/players/append_key_inactive {display:"G"}
$execute if data storage pandamium:temp {next_characters:["h"]} run function pandamium:triggers/warp/players/append_key {search:"$(search)",character:"h",display:"H"}
execute unless data storage pandamium:temp {next_characters:["h"]} run function pandamium:triggers/warp/players/append_key_inactive {display:"H"}
$execute if data storage pandamium:temp {next_characters:["i"]} run function pandamium:triggers/warp/players/append_key {search:"$(search)",character:"i",display:"I"}
execute unless data storage pandamium:temp {next_characters:["i"]} run function pandamium:triggers/warp/players/append_key_inactive {display:"I"}
data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:""}],width:400}
$execute if data storage pandamium:temp {next_characters:["j"]} run function pandamium:triggers/warp/players/append_key {search:"$(search)",character:"j",display:"J"}
execute unless data storage pandamium:temp {next_characters:["j"]} run function pandamium:triggers/warp/players/append_key_inactive {display:"J"}
$execute if data storage pandamium:temp {next_characters:["k"]} run function pandamium:triggers/warp/players/append_key {search:"$(search)",character:"k",display:"K"}
execute unless data storage pandamium:temp {next_characters:["k"]} run function pandamium:triggers/warp/players/append_key_inactive {display:"K"}
$execute if data storage pandamium:temp {next_characters:["l"]} run function pandamium:triggers/warp/players/append_key {search:"$(search)",character:"l",display:"L"}
execute unless data storage pandamium:temp {next_characters:["l"]} run function pandamium:triggers/warp/players/append_key_inactive {display:"L"}
$execute if data storage pandamium:temp {next_characters:["m"]} run function pandamium:triggers/warp/players/append_key {search:"$(search)",character:"m",display:"M"}
execute unless data storage pandamium:temp {next_characters:["m"]} run function pandamium:triggers/warp/players/append_key_inactive {display:"M"}
$execute if data storage pandamium:temp {next_characters:["n"]} run function pandamium:triggers/warp/players/append_key {search:"$(search)",character:"n",display:"N"}
execute unless data storage pandamium:temp {next_characters:["n"]} run function pandamium:triggers/warp/players/append_key_inactive {display:"N"}
$execute if data storage pandamium:temp {next_characters:["o"]} run function pandamium:triggers/warp/players/append_key {search:"$(search)",character:"o",display:"O"}
execute unless data storage pandamium:temp {next_characters:["o"]} run function pandamium:triggers/warp/players/append_key_inactive {display:"O"}
$execute if data storage pandamium:temp {next_characters:["p"]} run function pandamium:triggers/warp/players/append_key {search:"$(search)",character:"p",display:"P"}
execute unless data storage pandamium:temp {next_characters:["p"]} run function pandamium:triggers/warp/players/append_key_inactive {display:"P"}
$execute if data storage pandamium:temp {next_characters:["q"]} run function pandamium:triggers/warp/players/append_key {search:"$(search)",character:"q",display:"Q"}
execute unless data storage pandamium:temp {next_characters:["q"]} run function pandamium:triggers/warp/players/append_key_inactive {display:"Q"}
$execute if data storage pandamium:temp {next_characters:["r"]} run function pandamium:triggers/warp/players/append_key {search:"$(search)",character:"r",display:"R"}
execute unless data storage pandamium:temp {next_characters:["r"]} run function pandamium:triggers/warp/players/append_key_inactive {display:"R"}
data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:""}],width:400}
$execute if data storage pandamium:temp {next_characters:["s"]} run function pandamium:triggers/warp/players/append_key {search:"$(search)",character:"s",display:"S"}
execute unless data storage pandamium:temp {next_characters:["s"]} run function pandamium:triggers/warp/players/append_key_inactive {display:"S"}
$execute if data storage pandamium:temp {next_characters:["t"]} run function pandamium:triggers/warp/players/append_key {search:"$(search)",character:"t",display:"T"}
execute unless data storage pandamium:temp {next_characters:["t"]} run function pandamium:triggers/warp/players/append_key_inactive {display:"T"}
$execute if data storage pandamium:temp {next_characters:["u"]} run function pandamium:triggers/warp/players/append_key {search:"$(search)",character:"u",display:"U"}
execute unless data storage pandamium:temp {next_characters:["u"]} run function pandamium:triggers/warp/players/append_key_inactive {display:"U"}
$execute if data storage pandamium:temp {next_characters:["v"]} run function pandamium:triggers/warp/players/append_key {search:"$(search)",character:"v",display:"V"}
execute unless data storage pandamium:temp {next_characters:["v"]} run function pandamium:triggers/warp/players/append_key_inactive {display:"V"}
$execute if data storage pandamium:temp {next_characters:["w"]} run function pandamium:triggers/warp/players/append_key {search:"$(search)",character:"w",display:"W"}
execute unless data storage pandamium:temp {next_characters:["w"]} run function pandamium:triggers/warp/players/append_key_inactive {display:"W"}
$execute if data storage pandamium:temp {next_characters:["x"]} run function pandamium:triggers/warp/players/append_key {search:"$(search)",character:"x",display:"X"}
execute unless data storage pandamium:temp {next_characters:["x"]} run function pandamium:triggers/warp/players/append_key_inactive {display:"X"}
$execute if data storage pandamium:temp {next_characters:["y"]} run function pandamium:triggers/warp/players/append_key {search:"$(search)",character:"y",display:"Y"}
execute unless data storage pandamium:temp {next_characters:["y"]} run function pandamium:triggers/warp/players/append_key_inactive {display:"Y"}
$execute if data storage pandamium:temp {next_characters:["z"]} run function pandamium:triggers/warp/players/append_key {search:"$(search)",character:"z",display:"Z"}
execute unless data storage pandamium:temp {next_characters:["z"]} run function pandamium:triggers/warp/players/append_key_inactive {display:"Z"}
$execute if data storage pandamium:temp {next_characters:["_"]} run function pandamium:triggers/warp/players/append_key {search:"$(search)",character:"_",display:"_"}
execute unless data storage pandamium:temp {next_characters:["_"]} run function pandamium:triggers/warp/players/append_key_inactive {display:"_"}
data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:""}],width:400}
$execute if data storage pandamium:temp {next_characters:["0"]} run function pandamium:triggers/warp/players/append_key {search:"$(search)",character:"0",display:"0"}
execute unless data storage pandamium:temp {next_characters:["0"]} run function pandamium:triggers/warp/players/append_key_inactive {display:"0"}
$execute if data storage pandamium:temp {next_characters:["1"]} run function pandamium:triggers/warp/players/append_key {search:"$(search)",character:"1",display:"1"}
execute unless data storage pandamium:temp {next_characters:["1"]} run function pandamium:triggers/warp/players/append_key_inactive {display:"1"}
$execute if data storage pandamium:temp {next_characters:["2"]} run function pandamium:triggers/warp/players/append_key {search:"$(search)",character:"2",display:"2"}
execute unless data storage pandamium:temp {next_characters:["2"]} run function pandamium:triggers/warp/players/append_key_inactive {display:"2"}
$execute if data storage pandamium:temp {next_characters:["3"]} run function pandamium:triggers/warp/players/append_key {search:"$(search)",character:"3",display:"3"}
execute unless data storage pandamium:temp {next_characters:["3"]} run function pandamium:triggers/warp/players/append_key_inactive {display:"3"}
$execute if data storage pandamium:temp {next_characters:["4"]} run function pandamium:triggers/warp/players/append_key {search:"$(search)",character:"4",display:"4"}
execute unless data storage pandamium:temp {next_characters:["4"]} run function pandamium:triggers/warp/players/append_key_inactive {display:"4"}
$execute if data storage pandamium:temp {next_characters:["5"]} run function pandamium:triggers/warp/players/append_key {search:"$(search)",character:"5",display:"5"}
execute unless data storage pandamium:temp {next_characters:["5"]} run function pandamium:triggers/warp/players/append_key_inactive {display:"5"}
$execute if data storage pandamium:temp {next_characters:["6"]} run function pandamium:triggers/warp/players/append_key {search:"$(search)",character:"6",display:"6"}
execute unless data storage pandamium:temp {next_characters:["6"]} run function pandamium:triggers/warp/players/append_key_inactive {display:"6"}
$execute if data storage pandamium:temp {next_characters:["7"]} run function pandamium:triggers/warp/players/append_key {search:"$(search)",character:"7",display:"7"}
execute unless data storage pandamium:temp {next_characters:["7"]} run function pandamium:triggers/warp/players/append_key_inactive {display:"7"}
$execute if data storage pandamium:temp {next_characters:["8"]} run function pandamium:triggers/warp/players/append_key {search:"$(search)",character:"8",display:"8"}
execute unless data storage pandamium:temp {next_characters:["8"]} run function pandamium:triggers/warp/players/append_key_inactive {display:"8"}
$execute if data storage pandamium:temp {next_characters:["9"]} run function pandamium:triggers/warp/players/append_key {search:"$(search)",character:"9",display:"9"}
execute unless data storage pandamium:temp {next_characters:["9"]} run function pandamium:triggers/warp/players/append_key_inactive {display:"9"}
execute if score <warp.search_length> variable matches 1.. run function pandamium:triggers/warp/players/append_search_controls with storage pandamium:templates macro.search
data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:"Matching players: ",color:"green"}],width:400}
execute if score <results> variable matches 0 run data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.body[-1].contents append value {text:"No matches",color:"gray",italic:true}
scoreboard players set <warp.search_index> variable 0
execute if score <results> variable matches 1.. run function pandamium:triggers/warp/players/append_search_results with storage pandamium:templates macro.search
execute if score <results> variable matches 11.. run data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.body[-1].contents append value {text:" …type more letters",color:"gray",italic:true}
$execute if score <warp.search_length> variable matches 1.. run function pandamium:triggers/warp/players/create_click_event {action:"add",search:"$(search)",label:"Add Player",name:"$(search)"}
execute if score <warp.search_length> variable matches 1.. run data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.actions append value {label:"Add Player",tooltip:"Add the complete typed username",action:{type:"minecraft:run_command",command:""}}
execute if score <warp.search_length> variable matches 1.. run data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.actions[-1].action.command set from storage pandamium:temp warp_players_add_command
# owner row: resolve the username now, dialogs do not resolve storage refs/selector in labels
data modify storage pandamium:temp trusted_lookup set value {}
data modify storage pandamium:temp trusted_lookup.id set from storage pandamium:temp warp_entry.owner
function pandamium:utils/database/players/load/from_id with storage pandamium:temp trusted_lookup
data modify storage pandamium:temp warp_owner_label set value [{text:"Owner ",color:"gold"}]
execute if data storage pandamium.db.players:io selected.entry.username run data modify storage pandamium:temp warp_owner_label append value {text:"",color:"white"}
execute if data storage pandamium.db.players:io selected.entry.username run data modify storage pandamium:temp warp_owner_label[-1].text set from storage pandamium.db.players:io selected.entry.username
data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.actions append value {label:"",tooltip:"Warp owner",action:{type:"minecraft:run_command",command:"trigger warp set -4"}}
function pandamium:utils/resolve_text_component {text_component:{storage:"pandamium:temp",nbt:"warp_owner_label",interpret:true},write_to:'storage pandamium:local functions."pandamium:triggers/warp/*".dialog.actions[-1].label'}
scoreboard players set <warp.trusted_loop> variable 0
execute store result score <warp.trusted_count> variable run data get storage pandamium:temp warp_entry.trusted
execute if score <warp.trusted_count> variable matches 10.. run data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.columns set value 2
execute if score <warp.trusted_count> variable matches 20.. run data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.columns set value 3
# cap the column growth at 4: larger trusted lists keep 4 columns
execute if score <warp.trusted_count> variable matches 30.. run data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.columns set value 4
# Initialize the macro index before the first call so a one-player list starts at index 0.
execute store result storage pandamium:temp warp.index int 1 run scoreboard players get <warp.trusted_loop> variable
function pandamium:triggers/warp/players/append_trusted_players with storage pandamium:temp warp
function pandamium:utils/show_dialog with storage pandamium:local functions."pandamium:triggers/warp/*"
