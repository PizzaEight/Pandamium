# Toggles a style key across every entry in the LAST line, preserving per-character colors.
# Arguments: owner, path, key, min
scoreboard players set <warp.line_count> variable 0
$execute store result score <warp.line_count> variable run data get storage pandamium:global player_warps[{owner:$(owner)}].$(path)
$scoreboard players set <warp.line_min> variable $(min)
execute if score <warp.line_count> variable < <warp.line_min> variable run return 0
# Choose add/remove from the first character; toggles always keep a line's style consistent.
data remove storage pandamium:temp warp_toggle.entries
$data modify storage pandamium:temp warp_toggle.entries set from storage pandamium:global player_warps[{owner:$(owner)}].$(path)[-1]
data remove storage pandamium:temp warp_toggle.remove
$execute if data storage pandamium:global player_warps[{owner:$(owner)}].$(path)[-1][0].$(key) run data modify storage pandamium:temp warp_toggle.remove set value 1b
# Rebuild the line from copied entries so each entry retains its own color and other component data.
$data modify storage pandamium:global player_warps[{owner:$(owner)}].$(path)[-1] set value []
function pandamium:triggers/warp/style/toggle_line_entries with storage pandamium:temp warp_toggle
