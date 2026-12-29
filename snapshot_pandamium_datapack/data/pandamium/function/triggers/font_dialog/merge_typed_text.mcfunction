# Merges the typed string (pandamium:temp font_dialog.typed, always {text:"<typed>"} from the dialog
# template) into the existing component (pandamium:temp font_dialog.keep), preserving top-level
# formatting (colour, styles, font, shadow): only the characters change. Per-character extras belonged
# to the old characters, so they are dropped; the typed string becomes the single flat text.
# Result lands in font_dialog.text.
data modify storage pandamium:temp font_dialog.text set from storage pandamium:temp font_dialog.keep
# Normalise font_dialog.text to a compound so .text/.extra can be addressed. Compounds pass through
# untouched; anything else (bare string/list) is rebuilt as {text:""} + wrapped content.
execute unless data storage pandamium:temp font_dialog.text{} run data modify storage pandamium:temp font_dialog.wrap_tmp set from storage pandamium:temp font_dialog.text
execute if data storage pandamium:temp font_dialog.text{} run data remove storage pandamium:temp font_dialog.wrap_tmp
execute if data storage pandamium:temp font_dialog.wrap_tmp run data modify storage pandamium:temp font_dialog.text set value {text:""}
execute if data storage pandamium:temp font_dialog.wrap_tmp[0] run data modify storage pandamium:temp font_dialog.text.extra set from storage pandamium:temp font_dialog.wrap_tmp
execute unless data storage pandamium:temp font_dialog.wrap_tmp[0] run data modify storage pandamium:temp font_dialog.text.text set from storage pandamium:temp font_dialog.wrap_tmp
data remove storage pandamium:temp font_dialog.wrap_tmp
data remove storage pandamium:temp font_dialog.text.extra
data modify storage pandamium:temp font_dialog.text.text set from storage pandamium:temp font_dialog.typed.text
data remove storage pandamium:temp font_dialog.typed
data remove storage pandamium:temp font_dialog.keep

