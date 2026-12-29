#> On-join: walks `player_warps` and refreshes the dynamic warp trigger of
# every warp owned by or shared with the joining player.
# Arguments: viewer, index
$execute unless data storage pandamium:global player_warps[$(index)] run return 0
$execute store result score <warp.jl_owner> variable run data get storage pandamium:global player_warps[$(index)].owner
$scoreboard players set <warp.jl_viewer> variable $(viewer)
scoreboard players set <warp.jl_match> variable 0
execute if score <warp.jl_owner> variable = <warp.jl_viewer> variable run scoreboard players set <warp.jl_match> variable 1
$execute store result score <warp.jl_trusted> variable if data storage pandamium:global player_warps[$(index)].trusted[{id:$(viewer)}]
execute if score <warp.jl_trusted> variable matches 1 run scoreboard players set <warp.jl_match> variable 1
# refresh the matched warp's dynamic trigger
execute if score <warp.jl_match> variable matches 1 run function pandamium:impl/warp_triggers/on_join/do_ensure_prep
# advance to the next warp
scoreboard players set <warp.jl_next> variable 0
$scoreboard players set <warp.jl_next> variable $(index)
scoreboard players add <warp.jl_next> variable 1
execute store result storage pandamium:temp warp_jl.index int 1 run scoreboard players get <warp.jl_next> variable
function pandamium:impl/warp_triggers/on_join/step with storage pandamium:temp warp_jl
