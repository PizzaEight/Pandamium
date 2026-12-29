function pandamium:utils/database/players/load/self
# fail if home does not exist
$execute store success score <home_exists> variable if data storage pandamium.db.players:io selected.entry.data.homes.$(home)
$execute if score <surface> variable matches 1 if score <home_exists> variable matches 0 run return run dialog show @s {type:"minecraft:notice",title:"Homes",body:{type:"minecraft:plain_message",contents:"Home $(home) has not been set!",width:400},action:{label:{translate:"gui.done"},action:{type:"run_command",command:"trigger homes set 1"}}}
$execute if score <surface> variable matches 0 if score <home_exists> variable matches 0 run return run tellraw @s [{text:"[Homes]",color:"dark_red"},{text:" Home $(home)",color:"red",bold:true},{text:" has not been set!",color:"red"}]
# check for mainhand item name
execute if score <surface> variable matches 1 unless items entity @s weapon.* * run return run dialog show @s {type:"minecraft:notice",title:"Homes",body:{type:"minecraft:plain_message",contents:"You are not holding an item! To rename a home, hold an item which has been renamed using an anvil.",width:400},action:{label:{translate:"gui.done"},action:{type:"run_command",command:"trigger homes set 1"}}}
execute if score <surface> variable matches 0 unless items entity @s weapon.* * run return run tellraw @s [{text:"[Homes]",color:"dark_red"},{text:" You are not holding an item! To rename a home, hold an item which has been renamed using an anvil.",color:"red"}]
item replace block 5 0 0 contents from entity @s weapon.mainhand
execute unless items entity @s weapon.mainhand * run item replace block 5 0 0 contents from entity @s weapon.offhand
execute if score <surface> variable matches 1 unless items block 5 0 0 contents *[custom_name] run return run dialog show @s {type:"minecraft:notice",title:"Homes",body:{type:"minecraft:plain_message",contents:"The item you are holding is not named! To rename a home, hold an item which has been renamed using an anvil.",width:400},action:{label:{translate:"gui.done"},action:{type:"run_command",command:"trigger homes set 1"}}}
execute if score <surface> variable matches 0 unless items block 5 0 0 contents *[custom_name] run return run tellraw @s [{text:"[Homes]",color:"dark_red"},{text:" The item you are holding is not named! To rename a home, hold an item which has been renamed using an anvil.",color:"red"}]
data modify storage pandamium:local functions."pandamium:triggers/namehome/*".text set from block 5 0 0 item.components.minecraft:custom_name
execute unless predicate pandamium:player/min_gameplay_perms/supporter run function pandamium:triggers/namehome/remove_formatting/main
# get home name
$data modify storage pandamium:temp home_name set value {text:"Home $(home)",bold:true}
$execute if data storage pandamium.db.players:io selected.entry.data.homes.$(home).name run data modify storage pandamium:temp home_name set value {text:"",extra:[{text:"",color:"white",italic:true,extra:[{storage:"pandamium.db.players:io",nbt:"selected.entry.data.homes.$(home).name",interpret:true}]},{text:" (Home $(home))"}]}
# fail if name is the same
$execute store result score <different> variable run data modify block 5 0 0 item.components."minecraft:custom_name" set from storage pandamium.db.players:io selected.entry.data.homes.$(home).name
$execute if score <surface> variable matches 1 if score <different> variable matches 0 if data storage pandamium.db.players:io selected.entry.data.homes.$(home).name run return run dialog show @s {type:"minecraft:notice",title:"Options",body:{type:"minecraft:plain_message",contents:[{text:"That home already has that name",color:"red",extra:[{text:"",color:"white",italic:true,extra:[{storage:"pandamium:local",nbt:"functions.'pandamium:triggers/namehome/*'.text",interpret:true}]}]},{text:"!"}],width:400},action:{label:{translate:"gui.done"},action:{type:"run_command",command:"trigger homes set 1"}}}
$execute if score <surface> variable matches 0 if score <different> variable matches 0 if data storage pandamium.db.players:io selected.entry.data.homes.$(home).name run return run tellraw @s [{text:"[Homes]",color:"dark_red"},{text:" That home already has that name ",color:"red",extra:[{text:"",color:"white",italic:true,extra:[{storage:"pandamium:local",nbt:"functions.'pandamium:triggers/namehome/*'.text",interpret:true}]}]},{text:"!",color:"red"}]
# ask to confirm rename
$execute if score <surface> variable matches 1 if score <do_rename> variable matches 0 if data storage pandamium.db.players:io selected.entry.data.homes.$(home).name run return run dialog show @s {type:"minecraft:confirmation",title:"",body:{type:"minecraft:plain_message",contents:[{text:" Are you sure you want to rename this home?"}],width:400},yes:{label:"Yes",action:{type:"run_command",command:"trigger homes set -$(home)000006"}},no:{label:"No",action:{type:"run_command",command:"trigger homes set 1"}}}
$execute if score <surface> variable matches 0 if score <do_rename> variable matches 0 if data storage pandamium.db.players:io selected.entry.data.homes.$(home).name run return run tellraw @s [{text:"[Homes]",color:"dark_red"},{text:" Are you sure you want to rename this home ",color:"red",extra:[{text:"",color:"white",italic:true,extra:[{storage:"pandamium:local",nbt:"functions.'pandamium:triggers/namehome/*'.text",interpret:true}]}]},{text:"? ",color:"red"},{text:"[✔]",color:"dark_green",hover_event:{action:"show_text",value:"Click to rename"},click_event:{action:"run_command",command:"trigger namehome set -$(home)"}}]
# print success
execute if score <surface> variable matches 0 run tellraw @s [{text:"",color:"green"},{text:"[Homes]",color:"dark_green"}," Renamed ",{storage:"pandamium:temp",nbt:"home_name",interpret:true}," to ",{text:"",color:"white",italic:true,extra:[{storage:"pandamium:local",nbt:"functions.'pandamium:triggers/namehome/*'.text",interpret:true}]},"!"]
# update home name
$data modify storage pandamium.db.players:io selected.entry.data.homes.$(home).name set from storage pandamium:local functions."pandamium:triggers/namehome/*".text
# update home plain_name
data modify storage do:io input set from storage pandamium:local functions."pandamium:triggers/namehome/*".text
function do:text/flatten
function do:str/alphanumeric
data modify storage pandamium:local functions."pandamium:triggers/namehome/*".plain_name set from storage do:io output
scoreboard players set <duplicate> variable 1
function pandamium:triggers/namehome/determine_duplicate with storage pandamium:local functions."pandamium:triggers/namehome/*"
$execute if score <duplicate> variable matches 0 run data modify storage pandamium.db.players:io selected.entry.data.homes.$(home).plain_name set from storage do:io output
$execute if score <duplicate> variable matches 1 run data modify storage pandamium:local functions."pandamium:triggers/namehome/*".home set value $(home)
 execute if score <duplicate> variable matches 1 run function pandamium:triggers/namehome/write_duplicate with storage pandamium:local functions."pandamium:triggers/namehome/*"
# add or update personal trigger
$function pandamium:impl/database/cache/refresh_personal_home_trigger/main {home:$(home)}
# save
function pandamium:utils/database/players/save
# if this rename came from the homes dialog, reopen the homes menu so the dialog stays open
execute if score <surface> variable matches 1 run scoreboard players set @s homes 1
