# Arguments: field. Rebuilds pandamium:text result.extra from font_saved_extra as {text, $(field)} entries — but only when
# at least one saved entry carries $(field). Same-style per-char data (e.g. gradient colours when recolouring text)
# is dropped by the flatten, so the result stays a single flat component instead of being pointlessly re-split.
data remove storage pandamium:temp font_adopt
data modify storage pandamium:temp font_adopt set value {entries:[],found:0b}
scoreboard players set <preserve.i> variable 0
$data modify storage pandamium:temp font_saved_idx set value {i:0,field:"$(field)"}
function pandamium:impl/font/apply_style/preserve/adopt_step with storage pandamium:temp font_saved_idx
execute unless data storage pandamium:temp font_adopt.found run return 1
data modify storage pandamium:text result.text set from storage pandamium:temp font_saved_parent_text
data modify storage pandamium:text result.extra set from storage pandamium:temp font_adopt.entries
return 1