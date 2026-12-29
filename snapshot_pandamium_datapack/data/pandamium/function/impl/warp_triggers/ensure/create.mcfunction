#> Creates (or refreshes) the dynamic warp trigger alias target.
# Arguments: alias, owner, selector, trigger_value (all read from warp_triggers)
execute if score <warp.skip> variable matches 1 run return 0
execute if score <warp.has_old> variable matches 1 run function pandamium:impl/warp_triggers/remove_target
$function pandamium:impl/dynamic_triggers/add_alias/main {alias:"$(alias)",trigger_name:"warp",config:"warp_names"}
$function pandamium:impl/dynamic_triggers/add_alias_target/main {alias:"$(alias)",trigger_name:"warp",target_selector:"$(selector)",trigger_value:$(trigger_value)}
$data modify storage pandamium:global player_warps[{owner:$(owner)}].trigger_uuid set from storage pandamium.dynamic_triggers:io newest_alias_target_uuid
$data modify storage pandamium:global player_warps[{owner:$(owner)}].trigger_alias set value "$(alias)"
