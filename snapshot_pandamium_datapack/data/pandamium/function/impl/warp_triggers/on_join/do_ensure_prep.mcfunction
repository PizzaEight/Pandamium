#> Stages the owner id and refreshes the matched warp's dynamic trigger
# (called from the on-join loop; the owner id is read from <warp.jl_owner>).
data modify storage pandamium:temp warp_ensure set value {}
execute store result storage pandamium:temp warp_ensure.owner int 1 run scoreboard players get <warp.jl_owner> variable
function pandamium:impl/warp_triggers/ensure/main with storage pandamium:temp warp_ensure
