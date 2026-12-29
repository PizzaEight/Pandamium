#> Copies one preserved segment entry back after applying/removing the selected style.
# Arguments: home, key, remove, entries, entry
execute unless data storage pandamium:temp namehome_toggle.entries[0] run return 0
data modify storage pandamium:temp namehome_toggle.entry set from storage pandamium:temp namehome_toggle.entries[0]
$execute if data storage pandamium:temp namehome_toggle{remove:1b} run data remove storage pandamium:temp namehome_toggle.entry.$(key)
$execute unless data storage pandamium:temp namehome_toggle{remove:1b} run data modify storage pandamium:temp namehome_toggle.entry.$(key) set value true
$data modify storage pandamium.db.players:io selected.entry.data.homes.$(home).name[-1] append from storage pandamium:temp namehome_toggle.entry
data remove storage pandamium:temp namehome_toggle.entries[0]
data remove storage pandamium:temp namehome_toggle.entry
function pandamium:triggers/namehome/edit/toggle_line_entries with storage pandamium:temp namehome_toggle
