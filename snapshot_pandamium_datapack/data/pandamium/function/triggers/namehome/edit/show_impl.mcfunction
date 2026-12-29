#> Loads the caller's home entry for naming (segment model like warp).
# Arguments: home
# The io 'selected' entry may have been cleared by a save in a previous action,
# so (re)load the caller's own data before reading the home.
execute unless data storage pandamium.db.players:io selected.entry run function pandamium:utils/database/players/load/self
data remove storage pandamium:temp namehome_entry
$data modify storage pandamium:temp namehome_entry set from storage pandamium.db.players:io selected.entry.data.homes.$(home)
execute unless data storage pandamium:temp namehome_entry run return run function pandamium:triggers/homes/print_menu/normal/main
function pandamium:triggers/namehome/edit/build
