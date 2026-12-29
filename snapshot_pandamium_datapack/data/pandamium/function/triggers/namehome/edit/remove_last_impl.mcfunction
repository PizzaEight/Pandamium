#> Pops the last [{text:"..."}] segment from the selected home.
# The leading "" at name[0] is never removed: only pop when a real segment exists at name[1].
# Arguments: home
$execute if data storage pandamium.db.players:io selected.entry.data.homes.$(home).name[1] run data remove storage pandamium.db.players:io selected.entry.data.homes.$(home).name[-1]
# keep plain_name in sync (cheap); only after an actual removal
$execute if data storage pandamium.db.players:io selected.entry.data.homes.$(home).name[1] run function pandamium:triggers/namehome/edit/apply_home {home:$(home)}
function pandamium:triggers/namehome/edit/show
