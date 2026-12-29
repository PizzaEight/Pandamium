# Shows the target player's warp trusted players list with [x] removal buttons.
# Arguments: owner
data remove storage pandamium:temp warp_entry
$data modify storage pandamium:temp warp_entry set from storage pandamium:global player_warps[{owner:$(owner)}]
execute unless data storage pandamium:temp warp_entry run return run tellraw @s [{text:"[Warp] ",color:"dark_red"},{text:" Target has no warp set.",color:"red"}]

# Check if any trusted players exist
execute unless data storage pandamium:temp warp_entry.trusted[0] run return run tellraw @s [{text:"[Warp] ",color:"dark_red"},{text:" Target has no trusted players.",color:"red"}]

# Build tellraw JSON in storage
tellraw @s {text:"=============================",color:"yellow"}
data modify storage pandamium:temp tellraw set value [{text:"",color:"yellow"},{text:"Trusted players for ",color:"yellow"},{storage:"pandamium:temp",nbt:"target",interpret:true,color:"yellow"},{text:"'s warp:",color:"yellow"}]

# Loop through trusted players; stage the owner id (read from the warp entry itself, no macro)
data modify storage pandamium:temp trusted_owner_id set from storage pandamium:temp warp_entry.owner
function pandamium:triggers/player_info/print_inspection_menu/warp_trusted_build_entry

# Tellraw from storage
tellraw @s {storage:"pandamium:temp",nbt:"tellraw",interpret:true}
tellraw @s {text:"=============================",color:"yellow"}