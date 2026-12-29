#> Appends the head entry of `out` to the LAST segment, then recurses on the tail.
# Arguments: home, out (remaining entries), entry (head entry, already copied out of `out`).
# Takes head/tail from the caller's snapshot (macro `with` freezes args at call time).
$data modify storage pandamium.db.players:io selected.entry.data.homes.$(home).name[-1] append from storage pandamium:temp namehome_write.entry
execute unless data storage pandamium:temp namehome_write.out[1] run return 0
data remove storage pandamium:temp namehome_write.out[0]
data remove storage pandamium:temp namehome_write.entry
data modify storage pandamium:temp namehome_write.entry set from storage pandamium:temp namehome_write.out[0]
function pandamium:triggers/namehome/edit/write_line_entry with storage pandamium:temp namehome_write
