# arguments: id
# Shows the target's warp in the player info inspection menu, formatted like homes.

# Bail if target has no warp
$execute unless data storage pandamium:global player_warps[{owner:$(id)}] run return 0

# Load warp entry into temp storage
$data modify storage pandamium:temp inspected_warp set from storage pandamium:global player_warps[{owner:$(id)}]

# Convert position doubles to integer scores for clean display
execute store result score <warp_x> variable run data get storage pandamium:temp inspected_warp.pos[0]
execute store result score <warp_y> variable run data get storage pandamium:temp inspected_warp.pos[1]
execute store result score <warp_z> variable run data get storage pandamium:temp inspected_warp.pos[2]

# Resolve dimension string to display name
data modify storage pandamium:temp arguments.dimension set from storage pandamium:temp inspected_warp.pos[3]
function pandamium:utils/get/dimension_name/from_string_id with storage pandamium:temp arguments

# Compute plain_name from warp name segments (same pipeline as homes)
data modify storage pandamium:temp namehome_plain.segments set value []
execute if data storage pandamium:temp inspected_warp.name[0] run data modify storage pandamium:temp namehome_plain.segments set from storage pandamium:temp inspected_warp.name
data modify storage pandamium:temp namehome_plain.result set value []
function pandamium:triggers/namehome/edit/plain_segment_loop
data modify storage do:io input set from storage pandamium:temp namehome_plain.result
function do:str/join
data modify storage do:io input set from storage do:io output
function do:str/alphanumeric
data modify storage pandamium:temp inspected_warp.plain_name set from storage do:io output
data remove storage pandamium:temp namehome_plain

# Build formatted warp entry like homes: • 1: <xyz> in <Dimension>'<plain_name>'
data modify storage pandamium:local functions."pandamium:triggers/player_info/print_inspection_menu/*".warp_formatted set value []
data modify storage pandamium:local functions."pandamium:triggers/player_info/print_inspection_menu/*".warp_formatted append value [{text:"• ",color:"gray",font:"minecraft:uniform"},{text:"1",color:"gold"},{text:": ",color:"gray"},{score:{name:"<warp_x>",objective:"variable"},color:"yellow"},{text:" ",color:"gray"},{score:{name:"<warp_y>",objective:"variable"},color:"yellow"},{text:" ",color:"gray"},{score:{name:"<warp_z>",objective:"variable"},color:"yellow"},{text:" in ",color:"gray"},{storage:"pandamium:temp",nbt:"dimension_name",interpret:true}]
execute if data storage pandamium:temp inspected_warp.name[1] run data modify storage pandamium:local functions."pandamium:triggers/player_info/print_inspection_menu/*".warp_formatted[-1] append value [{text:" '"},{storage:"pandamium:temp",nbt:"inspected_warp.plain_name",interpret:true,color:"white",italic:true},{text:"'",color:"white",italic:true}]

# Output: warp: 1 with hover + [👁] button ($ macro line: $(encoded_menu) is substituted from arguments at invocation, like homes)
$tellraw @s [{text:" warp: ",color:"gold"},{text:"1",color:"yellow",hover_event:{action:"show_text",value:{storage:"pandamium:local",nbt:"functions.'pandamium:triggers/player_info/print_inspection_menu/*'.warp_formatted[]",interpret:true,separator:"\n"}}},{text:" "},{text:"[👁]",color:"blue",hover_event:{action:"show_text",value:[{text:"Click to see ",color:"blue"},{storage:"pandamium:temp",nbt:"target",interpret:true},{text:"'s "},{text:"warps",bold:true}]},click_event:{action:"run_command",command:"trigger warp set $(encoded_menu)"}}]