# Shows detailed warp info as a tellraw message.
# Arguments: owner
data remove storage pandamium:temp warp_entry
$data modify storage pandamium:temp warp_entry set from storage pandamium:global player_warps[{owner:$(owner)}]
execute unless data storage pandamium:temp warp_entry run return run tellraw @s [{text:"[Warp] ",color:"dark_red"},{text:" Target has no warp set.",color:"red"}]

# Build info tellraw in storage
data modify storage pandamium:temp tellraw set value [{text:"",color:"yellow"},{text:"Warp Info for ",color:"yellow"},{storage:"pandamium:temp",nbt:"target",interpret:true,color:"yellow"},{text:":",color:"yellow"},{text:"\n",color:"yellow"}]

# Position
execute store result score <warp_x> variable run data get storage pandamium:temp warp_entry.pos[0]
execute store result score <warp_y> variable run data get storage pandamium:temp warp_entry.pos[1]
execute store result score <warp_z> variable run data get storage pandamium:temp warp_entry.pos[2]
data modify storage pandamium:temp tellraw append value [{text:"Position: ",color:"gray"},{score:{name:"<warp_x>",objective:"variable"},color:"yellow"},{text:" ",color:"gray"},{score:{name:"<warp_y>",objective:"variable"},color:"yellow"},{text:" ",color:"gray"},{score:{name:"<warp_z>",objective:"variable"},color:"yellow"},{text:"\n",color:"gray"}]

# Dimension
data modify storage pandamium:temp arguments.dimension set from storage pandamium:temp warp_entry.pos[3]
function pandamium:utils/get/dimension_name/from_string_id with storage pandamium:temp arguments
data modify storage pandamium:temp tellraw append value [{text:"Dimension: ",color:"gray"},{storage:"pandamium:temp",nbt:"dimension_name",interpret:true,color:"white"},{text:"\n",color:"gray"}]

# Slot
data modify storage pandamium:temp tellraw append value [{text:"Warp Slot: ",color:"gray"},{text:"1",color:"yellow"},{text:"\n",color:"gray"}]

# ID (plain_name)
execute if data storage pandamium:temp warp_entry.name[1] run data modify storage pandamium:temp tellraw append value [{text:"ID: ",color:"gray"},{storage:"pandamium:temp",nbt:"warp_entry.plain_name",interpret:true,color:"yellow"},{text:"\n",color:"gray"}]

# Time set (hour_id)
execute store result score <hour_id> variable run data get storage pandamium:temp warp_entry.hour_id
execute if score <hour_id> variable matches 1.. run function pandamium:utils/get/date/from_hour_id_score
execute if score <hour_id> variable matches 1.. run data modify storage pandamium:temp tellraw append value [{text:"Time Set: ",color:"gray"},{score:{name:"<day>",objective:"variable"},color:"gray"},{text:"/",color:"gray"},{score:{name:"<month>",objective:"variable"},color:"gray"},{text:"/",color:"gray"},{score:{name:"<year>",objective:"variable"},color:"gray"},{text:" at ",color:"gray"},{score:{name:"<hour>",objective:"variable"},color:"gray"},{text:":00",color:"gray"},{text:"\n",color:"gray"}]
execute unless score <hour_id> variable matches 1.. run data modify storage pandamium:temp tellraw append value [{text:"Time Set: ",color:"gray"},{text:"Before 22/05/2024",color:"gray"},{text:"\n",color:"gray"}]

# Description
execute if data storage pandamium:temp warp_entry.description[1] run data modify storage pandamium:temp tellraw append value [{text:"Description: ",color:"gray"},{storage:"pandamium:temp",nbt:"warp_entry.description",interpret:true,color:"white"}]

tellraw @s {storage:"pandamium:temp",nbt:"tellraw",interpret:true}
