#> One scan step for dup_find: try the current candidate plain_name.
#> try = 1 -> the base name (no suffix); try >= 2 -> "<name>-<try>".
#> A candidate is AVAILABLE to this warp when no OTHER warp holds it (nobody holds
#> it, or only this same owner does -> idempotent re-runs keep the same value).
#> Arguments (from storage): owner, plain_name, try (current n); score <warp.dup_taken>
#> holds 1 when the CURRENT candidate is taken by another warp (set by caller/previous step).
#> Ends the scan when an available candidate is found and claimed, or after the cap.
#> IMPORTANT: $(plain_name) and $(try) are set BEFORE this function is invoked (in
#> dup_find, and at the end of the previous step before recursing). With `with storage`,
#> macro args are the invocation-time snapshot, so never build a new field mid-function
#> and expect a later $(...) in the SAME call to see it. n/try are advanced only AFTER
#> the probe, right before the recursive call, so the next snapshot carries the next try.
execute if score <warp.dup_taken> variable matches 0 run return 0
# probe the candidate: base name for try 1, "<name>-<try>" for try >= 2
$execute if score <warp.dup_n> variable matches 1 store result score <warp.dup_any> variable if data storage pandamium:global player_warps[{plain_name:"$(plain_name)"}].owner
$execute if score <warp.dup_n> variable matches 1 store result score <warp.dup_mine> variable if data storage pandamium:global player_warps[{plain_name:"$(plain_name)",owner:$(owner)}].owner
$execute if score <warp.dup_n> variable matches 2.. store result score <warp.dup_any> variable if data storage pandamium:global player_warps[{plain_name:"$(plain_name)-$(try)"}].owner
$execute if score <warp.dup_n> variable matches 2.. store result score <warp.dup_mine> variable if data storage pandamium:global player_warps[{plain_name:"$(plain_name)-$(try)",owner:$(owner)}].owner
# taken by another = held by someone but not by me
scoreboard players set <warp.dup_taken> variable 0
execute if score <warp.dup_any> variable matches 1 if score <warp.dup_mine> variable matches 0 run scoreboard players set <warp.dup_taken> variable 1
# available -> claim it (base name for try 1, suffixed for try >= 2) and stop the scan
$execute if score <warp.dup_taken> variable matches 0 if score <warp.dup_n> variable matches 1 run data modify storage pandamium:global player_warps[{owner:$(owner)}].plain_name set value "$(plain_name)"
$execute if score <warp.dup_taken> variable matches 0 if score <warp.dup_n> variable matches 2.. run data modify storage pandamium:global player_warps[{owner:$(owner)}].plain_name set value "$(plain_name)-$(try)"
execute if score <warp.dup_taken> variable matches 0 run return 0
# taken by another -> advance n/try (for the next snapshot) and recurse
scoreboard players add <warp.dup_n> variable 1
execute if score <warp.dup_n> variable >= #warp.dup_max constant run return 0
execute store result storage pandamium:temp warp_dup.try int 1 run scoreboard players get <warp.dup_n> variable
function pandamium:impl/warp_triggers/ensure/dup_scan with storage pandamium:temp warp_dup