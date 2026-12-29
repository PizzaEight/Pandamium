# Copies one preserved line entry back after applying/removing the selected style.
# Arguments: owner, path, key, remove, entries, entry
execute unless data storage pandamium:temp warp_toggle.entries[0] run return 0
data modify storage pandamium:temp warp_toggle.entry set from storage pandamium:temp warp_toggle.entries[0]
$execute if data storage pandamium:temp warp_toggle{remove:1b} run data remove storage pandamium:temp warp_toggle.entry.$(key)
$execute unless data storage pandamium:temp warp_toggle{remove:1b} run data modify storage pandamium:temp warp_toggle.entry.$(key) set value true
$execute if data storage pandamium:temp warp_toggle{path:"name"} run data modify storage pandamium:global player_warps[{owner:$(owner)}].name[-1] append from storage pandamium:temp warp_toggle.entry
$execute unless data storage pandamium:temp warp_toggle{path:"name"} run data modify storage pandamium:global player_warps[{owner:$(owner)}].description[-1] append from storage pandamium:temp warp_toggle.entry
data remove storage pandamium:temp warp_toggle.entries[0]
data remove storage pandamium:temp warp_toggle.entry
function pandamium:triggers/warp/style/toggle_line_entries with storage pandamium:temp warp_toggle
