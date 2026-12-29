#> Writes one flattened entry back to the LAST segment.
# Arguments: home, entry.
$data modify storage pandamium.db.players:io selected.entry.data.homes.$(home).name[-1] set value []
data modify storage pandamium:temp namehome_flat_write.entry_copy set from storage pandamium:temp namehome_flat_write.entry
$data modify storage pandamium.db.players:io selected.entry.data.homes.$(home).name[-1] append from storage pandamium:temp namehome_flat_write.entry_copy
data remove storage pandamium:temp namehome_flat_write.entry_copy
