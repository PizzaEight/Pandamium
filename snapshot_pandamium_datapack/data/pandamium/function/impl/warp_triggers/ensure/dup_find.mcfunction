#> Claims the lowest free plain_name for this warp: the base name if available,
#> otherwise the first free "<name>-<n>" (n = 2..MAX). Idempotent: a slot already
#> held by THIS warp is always available, so re-running keeps the same value.
#> Arguments (from storage): owner, plain_name (the freshly computed base name)
#> The caller (ensure/main) has NOT written the plain_name into this warp; this
#> function performs ALL plain_name writes itself.
# cap for the scan (base name, then "<name>-2" .. "<name>-50"); set here, not in load,
# so the scan works even on the very first tick after a datapack swap without a load tick gap
scoreboard players set #warp.dup_max constant 50
# first candidate is the base name (try 1); dup_scan advances n/try before each recursion
scoreboard players set <warp.dup_n> variable 1
scoreboard players set <warp.dup_taken> variable 1
data modify storage pandamium:temp warp_dup.try set value 1
function pandamium:impl/warp_triggers/ensure/dup_scan with storage pandamium:temp warp_dup