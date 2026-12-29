# Appends gray italic " - owner: <username>" to the tooltip being staged in `warp_entry_tooltip`.
# `warp_entry` must hold the warp; owner name is resolved from the player database.
data remove storage pandamium:temp warp_owner_suffix
data modify storage pandamium:temp warp_owner_lookup set value {}
data modify storage pandamium:temp warp_owner_lookup.id set from storage pandamium:temp warp_entry.owner
function pandamium:utils/database/players/load/from_id with storage pandamium:temp warp_owner_lookup
# No leading newline when there is no description above (avoids a blank first line):
execute if data storage pandamium:temp warp_entry_tooltip[0] run data modify storage pandamium:temp warp_owner_suffix set value [{text:"\n- Owner: ",color:"gray",italic:true},{text:"",color:"gray",italic:true}]
execute unless data storage pandamium:temp warp_entry_tooltip[0] run data modify storage pandamium:temp warp_owner_suffix set value [{text:"- Owner: ",color:"gray",italic:true},{text:"",color:"gray",italic:true}]
execute if data storage pandamium.db.players:io selected.entry.username run data modify storage pandamium:temp warp_owner_suffix[-1].text set from storage pandamium.db.players:io selected.entry.username
execute if data storage pandamium.db.players:io selected.entry.username run data modify storage pandamium:temp warp_entry_tooltip append from storage pandamium:temp warp_owner_suffix[]
