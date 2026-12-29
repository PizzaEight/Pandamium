# arguments (from storage): owner, cand (the resolved candidate plain_name)
# Writes the candidate into the warp's stored plain_name.
# $-escaped for the macro, homes-style (write_duplicate.mcfunction).
$data modify storage pandamium:global player_warps[{owner:$(owner)}].plain_name set value "$(cand)"