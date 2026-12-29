# Arguments: i, field. One positional step of the extra restore.
$execute if data storage pandamium:text result.extra[$(i)] if data storage pandamium:temp font_saved_extra[$(i)].$(field) run data modify storage pandamium:text result.extra[$(i)].$(field) set from storage pandamium:temp font_saved_extra[$(i)].$(field)
$execute if data storage pandamium:text result.extra[$(i)] run scoreboard players add <preserve.i> variable 1
execute store result storage pandamium:temp font_saved_idx.i int 1 run scoreboard players get <preserve.i> variable
$execute if data storage pandamium:text result.extra[$(i)] run function pandamium:impl/font/apply_style/preserve/restore_step with storage pandamium:temp font_saved_idx