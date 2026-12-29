# Appends the fallback display name for an unnamed shared warp.
data modify storage pandamium:temp warp_owner_lookup set value {}
data modify storage pandamium:temp warp_owner_lookup.id set from storage pandamium:temp warp_entry.owner
function pandamium:utils/database/players/load/from_id with storage pandamium:temp warp_owner_lookup
execute if data storage pandamium.db.players:io selected.entry.username run data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.actions[-1].label append value {text:"",color:"white",bold:true}
execute if data storage pandamium.db.players:io selected.entry.username run data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.actions[-1].label[-1].text set from storage pandamium.db.players:io selected.entry.username
data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.actions[-1].label append value {text:"'s Warp",color:"white",bold:true}
