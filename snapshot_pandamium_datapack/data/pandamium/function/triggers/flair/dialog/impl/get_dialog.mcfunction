data modify storage pandamium:local functions."pandamium:triggers/flair/*".dialog set from storage pandamium:dictionary flair_menu
execute unless predicate pandamium:can_have_flair run data modify storage pandamium:local functions."pandamium:triggers/flair/*".dialog.body insert 1 value {type:"minecraft:plain_message",width:400,contents:[{color:"red",text:"Only high-scorers from last month's leader boards and Patreon supporters can set a flair! You can check out our ",hover_event:{action:"show_text",value:[{color:"aqua",text:"Click to join our "},{bold:true,text:"Discord Server"}]},click_event:{action:"open_url",url:"http://discord.pandamium.eu"},extra:[{bold:true,text:"discord server"}," for more information on how to support us, or try to get into the top ten of a monthly leaderboard!"]}]}
function pandamium:utils/database/players/load/self
# Clean up flair data for non-supporters who have flair data when opening the dialog
execute unless predicate pandamium:can_have_flair if data storage pandamium.db.players:io selected.entry.data.flair.type run function pandamium:utils/database/player_cache/load/self
execute unless predicate pandamium:can_have_flair if data storage pandamium.db.players:io selected.entry.data.flair.type run data remove storage pandamium.db.player_cache:io selected.entry.flair
execute unless predicate pandamium:can_have_flair if data storage pandamium.db.players:io selected.entry.data.flair.type run function pandamium:utils/database/player_cache/save
execute unless predicate pandamium:can_have_flair if data storage pandamium.db.players:io selected.entry.data.flair.type run data remove storage pandamium.db.players:io selected.entry.data.flair
execute unless predicate pandamium:can_have_flair if data storage pandamium.db.players:io selected.entry.data.flair.type run function pandamium:utils/database/players/save
data remove storage pandamium:local functions."pandamium:triggers/flair/*".current_type
data remove storage pandamium:local functions."pandamium:triggers/flair/*".current_value
function pandamium:triggers/flair/get_current_flair with storage pandamium.db.players:io selected.entry.data.flair
function pandamium:utils/triggers/disable_player_suffixes
data modify storage do:io input set value [{selector:"@s"}," ",{shadow_color:0,storage:"pandamium:local",nbt:'functions."pandamium:triggers/flair/*".current_value',interpret:true}]
function do:text/resolve
data modify storage pandamium:local functions."pandamium:triggers/flair/*".preview_color set from storage do:io output.color
data modify storage pandamium:local functions."pandamium:triggers/flair/*".preview_color set from storage pandamium.db.players:io selected.entry.data.flair.color
data modify storage pandamium:local functions."pandamium:triggers/flair/*".dialog.body[{__preview__:true}].contents[{__preview__:true}] set from storage do:io output
function pandamium:utils/resolve_text_component {text_component:{selector:"@s"},write_to:'storage pandamium:local functions."pandamium:triggers/flair/*".dialog.actions[].tooltip[{__username__:true}]'}
data modify storage pandamium:local functions."pandamium:triggers/flair/*".dialog.actions[{__colorable__:true}].tooltip[{__value__:true}].color set from storage pandamium:local functions."pandamium:triggers/flair/*".preview_color
data modify storage pandamium:local functions."pandamium:triggers/flair/*".dialog.exit_action set value {label:"Close",action:{type:"minecraft:run_command",command:"trigger flair set -3"}}
execute if score @s flair.dialog_origin matches 1 run data modify storage pandamium:local functions."pandamium:triggers/flair/*".dialog.exit_action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger flair set -5"}}
