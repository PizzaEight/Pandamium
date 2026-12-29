# Sends "Teleported to <owner>'s Warp!" for unnamed warps.
# Looks up the owner's username from warp_entry.owner instead of showing the viewer.
data modify storage pandamium:temp warp_owner_lookup set value {}
data modify storage pandamium:temp warp_owner_lookup.id set from storage pandamium:temp warp_entry.owner
function pandamium:utils/database/players/load/from_id with storage pandamium:temp warp_owner_lookup
execute if data storage pandamium.db.players:io selected.entry.username run tellraw @s [{text:"[Warp]",color:"dark_green"},{text:" Teleported to ",color:"green"},{storage:"pandamium.db.players:io",nbt:"selected.entry.username",interpret:true,bold:true},{text:"'s Warp!",color:"green"}]
execute unless data storage pandamium.db.players:io selected.entry.username run tellraw @s [{text:"[Warp]",color:"dark_green"},{text:" Teleported to ",color:"green"},{selector:"@s",color:"white",bold:true},{text:"'s Warp!",color:"green"}]
data remove storage pandamium:temp warp_owner_lookup
