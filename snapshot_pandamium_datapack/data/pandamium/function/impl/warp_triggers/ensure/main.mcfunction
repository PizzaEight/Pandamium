# Creates or refreshes the dynamic `warp.<name>` alias target for one warp.
# Arguments: owner
# Idempotent: only rebuilds the alias target when the warp's alias changed.
# Enables the dynamic_trigger_enabled.<alias> flag for every trusted player.
$execute unless data storage pandamium:global player_warps[{owner:$(owner)}] run return 0
# remember the warp's current trigger state
data remove storage pandamium:temp warp_triggers.old_uuid
data remove storage pandamium:temp warp_triggers.old_alias
$data modify storage pandamium:temp warp_triggers.old_uuid set from storage pandamium:global player_warps[{owner:$(owner)}].trigger_uuid
$data modify storage pandamium:temp warp_triggers.old_alias set from storage pandamium:global player_warps[{owner:$(owner)}].trigger_alias
execute store result score <warp.has_old> variable if data storage pandamium:temp warp_triggers.old_uuid
execute store result storage pandamium:temp warp_triggers.has_old int 1 run scoreboard players get <warp.has_old> variable
# compute the warp's plain_name
data remove storage pandamium:temp warp_input
$data modify storage pandamium:temp warp_input.name set from storage pandamium:global player_warps[{owner:$(owner)}].name
function pandamium:impl/warp_triggers/compute_plain_name
# duplicate-name handling, homes-style: if another warp already uses this plain_name,
# this warp's stored plain_name BECOMES "<name>-2", "<name>-3", ... (nth duplicate).
# Runs on every ensure, so a later rename that collides gets numbered too.
# dup_find scans "<name>-2".."<name>-50" and writes the FIRST FREE suffixed name (or
# nothing at all when the base name is unique — including this warp still holding a
# previous "<name>-n" from an older ensure; the scan only claims a free slot, so an
# already-correct suffix stays put and the base name is never re-written over it).
data modify storage pandamium:temp warp_dup set value {}
$data modify storage pandamium:temp warp_dup.owner set value $(owner)
data modify storage pandamium:temp warp_dup.plain_name set from storage pandamium:temp warp_input.plain_name
execute unless data storage pandamium:temp warp_input{plain_name:""} run function pandamium:impl/warp_triggers/ensure/dup_find with storage pandamium:temp warp_dup
data remove storage pandamium:temp warp_dup
# read the FINAL stored plain_name (base, or "<name>-n" on collision) for the alias
$data modify storage pandamium:temp warp_final_plain set from storage pandamium:global player_warps[{owner:$(owner)}].plain_name
# resolve the owner's username (needed only for the unnamed fallback).
# Direct entries[{id:...}] query, NOT load/from_id: the id_indexes maps are rebuilt
# asynchronously after a reload, so during the forced on_join right after /reload they are
# still empty and the lookup would fail -> the alias would never be re-registered
# (homes avoid this by registering straight from the already-loaded entry).
$execute unless data storage pandamium.db.players:data entries[{id:$(owner)}].username run return 0
$data modify storage pandamium:temp warp_owner_username set from storage pandamium.db.players:data entries[{id:$(owner)}].username
# compose the alias: named warp -> warp.<plain_name>, unnamed -> warp.<username>_s_warp
data modify storage do:io input set value ["warp."]
execute if score <warp.named> variable matches 1 run data modify storage do:io input append from storage pandamium:temp warp_final_plain
execute if score <warp.named> variable matches 0 run data modify storage do:io input append from storage pandamium:temp warp_owner_username
execute if score <warp.named> variable matches 0 run data modify storage do:io input append value "_s_warp"
function do:str/join
data modify storage pandamium:temp warp_triggers.alias set from storage do:io output
execute if data storage pandamium:temp warp_triggers{alias:"warp."} run return 0
data remove storage pandamium:temp warp_owner_username
# compose the execution selector: every player holding the alias flag
data modify storage do:io input set value []
data modify storage do:io input append value "@a[scores={dynamic_trigger_enabled."
data modify storage do:io input append from storage pandamium:temp warp_triggers.alias
data modify storage do:io input append value "=1}]"
function do:str/join
data modify storage pandamium:temp warp_triggers.selector set from storage do:io output
# trigger value = 2000000 + owner id
scoreboard players set <warp.tv> variable 2000000
scoreboard players set <warp.tv_owner> variable 0
$scoreboard players set <warp.tv_owner> variable $(owner)
scoreboard players operation <warp.tv> variable += <warp.tv_owner> variable
execute store result storage pandamium:temp warp_triggers.trigger_value int 1 run scoreboard players get <warp.tv> variable
# skip rebuilding when the stored trigger already points at this alias
# stage the old target for removal (only consumed when has_old = 1)
data modify storage pandamium:temp warp_remove set value {}
data modify storage pandamium:temp warp_remove.uuid set from storage pandamium:temp warp_triggers.old_uuid
function pandamium:impl/warp_triggers/ensure/compare with storage pandamium:temp warp_triggers
execute store result storage pandamium:temp warp_triggers.skip int 1 run scoreboard players get <warp.skip> variable
# create needs owner for $(owner) on its trigger_uuid/trigger_alias lines
$data modify storage pandamium:temp warp_triggers.owner set value $(owner)
# create -> remove_target -> remove_alias_target cycles the OLD alias while it still
# exists, before removing the target/pruning the alias. Cycling after removal can
# resurrect or fail to clear the old suggestion.
function pandamium:impl/warp_triggers/ensure/create with storage pandamium:temp warp_triggers
# enable the flag for every currently-trusted player of this warp
data modify storage pandamium:temp warp_ef set value {}
data modify storage pandamium:temp warp_ef.alias set from storage pandamium:temp warp_triggers.alias
$data modify storage pandamium:temp warp_ef.owner set value $(owner)
scoreboard players set <warp.ef_index> variable 0
execute store result storage pandamium:temp warp_ef.index int 1 run scoreboard players get <warp.ef_index> variable
function pandamium:impl/warp_triggers/ensure/enable_loop with storage pandamium:temp warp_ef
# the owner must also hold the flag: the per-tick enable command only enables the
# alias objective for players with dynamic_trigger_enabled.<alias>=1, and
# enable_loop covers trusted players only — without this the owner could never
# use /trigger warp.<name>.
scoreboard players set <warp.ef_owner> variable 0
$scoreboard players set <warp.ef_owner> variable $(owner)
execute store result storage pandamium:temp warp_ef1.id int 1 run scoreboard players get <warp.ef_owner> variable
data modify storage pandamium:temp warp_ef1.alias set from storage pandamium:temp warp_triggers.alias
function pandamium:impl/warp_triggers/ensure/enable_one with storage pandamium:temp warp_ef1
# cycle the warp alias so every online client (owner + trusted) refreshes its /trigger
# suggestions. The per-tick post line re-enables it next tick for flag=1 players only.
data modify storage pandamium:temp warp_cycle set value {trigger_name:"warp"}
data modify storage pandamium:temp warp_cycle.alias set from storage pandamium:temp warp_triggers.alias
function pandamium:impl/dynamic_triggers/cycle_objective/main with storage pandamium:temp warp_cycle
data remove storage pandamium:temp warp_cycle
