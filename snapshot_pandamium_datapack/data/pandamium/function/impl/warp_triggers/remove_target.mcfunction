#> Removes one dynamic trigger alias target by uuid staged in
# `pandamium:temp warp_remove.uuid`. Caller gates on existence.
function pandamium:impl/dynamic_triggers/remove_alias_target/main with storage pandamium:temp warp_remove
