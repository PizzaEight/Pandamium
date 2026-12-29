# Shows the target player's warps as a tellraw "Warps List" menu.
# Arguments: owner
data remove storage pandamium:temp warp_entry
$data modify storage pandamium:temp warp_entry set from storage pandamium:global player_warps[{owner:$(owner)}]
execute unless data storage pandamium:temp warp_entry run return run tellraw @s [{text:"[Warp] ",color:"dark_red"},{text:" Target has no warp set.",color:"red"}]

# Compute plain_name for display
data modify storage pandamium:temp namehome_plain.segments set value []
execute if data storage pandamium:temp warp_entry.name[0] run data modify storage pandamium:temp namehome_plain.segments set from storage pandamium:temp warp_entry.name
data modify storage pandamium:temp namehome_plain.result set value []
function pandamium:triggers/namehome/edit/plain_segment_loop
data modify storage do:io input set from storage pandamium:temp namehome_plain.result
function do:str/join
data modify storage do:io input set from storage do:io output
function do:str/alphanumeric
data modify storage pandamium:temp warp_entry.plain_name set from storage do:io output
data remove storage pandamium:temp namehome_plain

# Resolve position and dimension
execute store result score <warp_x> variable run data get storage pandamium:temp warp_entry.pos[0]
execute store result score <warp_y> variable run data get storage pandamium:temp warp_entry.pos[1]
execute store result score <warp_z> variable run data get storage pandamium:temp warp_entry.pos[2]
data modify storage pandamium:temp arguments.dimension set from storage pandamium:temp warp_entry.pos[3]
function pandamium:utils/get/dimension_name/from_string_id with storage pandamium:temp arguments

# Time set
execute store result score <hour_id> variable run data get storage pandamium:temp warp_entry.hour_id
execute if score <hour_id> variable matches 1.. run function pandamium:utils/get/date/from_hour_id_score

# Build base hover for the [ℹ] button: position + dimension + slot + id + time set
data modify storage pandamium:temp warp_info_hover set value [{score:{name:"<warp_x>",objective:"variable"},color:"yellow"},{text:" "},{score:{name:"<warp_y>",objective:"variable"},color:"yellow"},{text:" "},{score:{name:"<warp_z>",objective:"variable"},color:"yellow"},{text:" in "},{storage:"pandamium:temp",nbt:"dimension_name",interpret:true},{text:"\nWarp Slot: ",color:"dark_gray"},{text:"1",color:"yellow"}]

# ID (only if warp has a name)
execute if data storage pandamium:temp warp_entry.name[1] run data modify storage pandamium:temp warp_info_hover append value [{text:"\nID: ",color:"dark_gray"},{storage:"pandamium:temp",nbt:"warp_entry.plain_name",interpret:true,color:"yellow"}]

# Time set portion of hover
execute if score <hour_id> variable matches 1.. run data modify storage pandamium:temp warp_time_tooltip set value [{score:{name:"<day>",objective:"variable"},color:"gray"},{text:"/"},{score:{name:"<month>",objective:"variable"},color:"gray"},{text:"/"},{score:{name:"<year>",objective:"variable"},color:"gray"},{text:" at ≈"},{score:{name:"<hour>",objective:"variable"},color:"gray"},{text:":00"}]
execute unless score <hour_id> variable matches 1.. run data modify storage pandamium:temp warp_time_tooltip set value [{text:"Before 22/05/2024",color:"gray"}]

data modify storage pandamium:temp warp_info_hover append value [{text:"\n\nTime Set:\n",color:"dark_gray"}]
data modify storage pandamium:temp warp_info_hover append from storage pandamium:temp warp_time_tooltip

# Conditionally append description to hover
execute if data storage pandamium:temp warp_entry.description[1] run data modify storage pandamium:temp warp_info_hover append value [{text:"\n\nDescription: ",color:"dark_gray"},{storage:"pandamium:temp",nbt:"warp_entry.description",interpret:true,color:"white"}]

# Build tellraw in storage (matches the Homes List header/footer structure exactly)
# ($(encoded_*) are bound from arguments at invocation; computed by warp_menu_target.mcfunction)
data modify storage pandamium:temp tellraw set value [{text:"======== ",color:"yellow"},{text:"Warps List",bold:true}," ========\n",{text:"Player: ",bold:true},{storage:"pandamium:temp",nbt:"target",interpret:true,color:"gold",bold:true}]

# Build warp entry line ($ macro line so $(encoded_*) are substituted, like the homes entry files)
$data modify storage pandamium:temp warp_entry_line set value [{text:"",color:"gold"},{text:"\n[→]",color:"blue",hover_event:{action:"show_text",value:[{text:"Click to teleport to ",color:"blue"},{storage:"pandamium:temp",nbt:"target",interpret:true},"'s warp"]},click_event:{action:"run_command",command:"trigger warp set $(encoded_tp)"}},{text:" "},{text:"[❌]",color:"dark_red",hover_event:{action:"show_text",value:[{text:"Click to delete ",color:"dark_red"},{storage:"pandamium:temp",nbt:"target",interpret:true},"'s warp"]},click_event:{action:"run_command",command:"trigger warp set $(encoded_delete)"}},{text:" "}]

# Name component (clickable to teleport)
execute if data storage pandamium:temp warp_entry.name[1] run data modify storage pandamium:temp warp_entry_line append from storage pandamium:temp warp_entry.name[][]
execute unless data storage pandamium:temp warp_entry.name[1] run data modify storage pandamium:temp warp_entry_line append value [{text:"Unnamed Warp",color:"gray",italic:true}]

$data modify storage pandamium:temp warp_entry_line append value [{text:" "},{text:"ℹ",color:"blue",hover_event:{action:"show_text",value:{storage:"pandamium:temp",nbt:"warp_info_hover[]",interpret:true,separator:""}}},{text:" "},{text:"👥",color:"blue",hover_event:{action:"show_text",value:[{text:"Click to manage ",color:"blue"},{storage:"pandamium:temp",nbt:"target",interpret:true},"'s ",{text:"trusted players",bold:true}]},click_event:{action:"run_command",command:"trigger warp set $(encoded_trusted)"}}]

data modify storage pandamium:temp tellraw append from storage pandamium:temp warp_entry_line
data modify storage pandamium:temp tellraw append value {text:"\n============================",color:"yellow"}
tellraw @s {storage:"pandamium:temp",nbt:"tellraw",interpret:true}
