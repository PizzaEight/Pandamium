# Arguments: i, field. One positional step of the extra adopt (collects into font_adopt.entries).
$execute if data storage pandamium:temp font_saved_extra[$(i)] run data modify storage pandamium:temp font_adopt.entries append value {}
$execute if data storage pandamium:temp font_adopt.entries[-1] run data modify storage pandamium:temp font_adopt.entries[-1].text set from storage pandamium:temp font_saved_extra[$(i)].text
$execute if data storage pandamium:temp font_adopt.entries[-1] if data storage pandamium:temp font_saved_extra[$(i)].$(field) run data modify storage pandamium:temp font_adopt.entries[-1].$(field) set from storage pandamium:temp font_saved_extra[$(i)].$(field)
$execute if data storage pandamium:temp font_saved_extra[$(i)].$(field) run data modify storage pandamium:temp font_adopt.found set value 1b
execute if data storage pandamium:temp font_adopt.entries[-1] run scoreboard players add <preserve.i> variable 1
execute store result storage pandamium:temp font_saved_idx.i int 1 run scoreboard players get <preserve.i> variable
$execute if data storage pandamium:temp font_saved_extra[$(i)] run function pandamium:impl/font/apply_style/preserve/adopt_step with storage pandamium:temp font_saved_idx