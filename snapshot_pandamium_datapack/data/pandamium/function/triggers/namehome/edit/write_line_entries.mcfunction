#> Resets the LAST segment to empty, then appends stashed entries one at a time.
# Arguments: home, out (list of per-char entries; head `entry` is split out here so recursion sees a frozen tail).
$data modify storage pandamium.db.players:io selected.entry.data.homes.$(home).name[-1] set value []
execute unless data storage pandamium:temp namehome_write.out[0] run return 0
data modify storage pandamium:temp namehome_write.entry set from storage pandamium:temp namehome_write.out[0]
function pandamium:triggers/namehome/edit/write_line_entry with storage pandamium:temp namehome_write
