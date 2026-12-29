# Arguments: field. Copies $(field) from pandamium:temp font_saved_extra onto pandamium:text result.extra positionally.
scoreboard players set <preserve.i> variable 0
$data modify storage pandamium:temp font_saved_idx set value {i:0,field:"$(field)"}
function pandamium:impl/font/apply_style/preserve/restore_step with storage pandamium:temp font_saved_idx