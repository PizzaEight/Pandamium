# Normalizes a warp description to the same leading empty style-reset sentinel as its name.
# Also updates the caller's cached warp_entry when one is loaded.
# Arguments: owner
scoreboard players set <warp.desc_head> variable -1
$execute store result score <warp.desc_head> variable run data get storage pandamium:global player_warps[{owner:$(owner)}].description[0]
$execute if score <warp.desc_head> variable matches ..-1 run data modify storage pandamium:global player_warps[{owner:$(owner)}].description set value [""]
$execute if score <warp.desc_head> variable matches 1.. run data modify storage pandamium:global player_warps[{owner:$(owner)}].description insert 0 value ""
execute if score <warp.desc_head> variable matches ..-1 run data modify storage pandamium:temp warp_entry.description set value [""]
execute if score <warp.desc_head> variable matches 1.. run data modify storage pandamium:temp warp_entry.description insert 0 value ""
