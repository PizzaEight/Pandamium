# Wraps a bare string/list result into a compound, preserving content. Called only when result is not
# already a compound. All lines run unconditionally inside (the caller checked once), so the copy cannot
# be skipped halfway the way a re-checked execute guard would.
data modify storage pandamium:temp font_string_tmp set from storage pandamium:text result
data modify storage pandamium:text result set value {text:""}
execute if data storage pandamium:temp font_string_tmp[0] run data modify storage pandamium:text result.extra set from storage pandamium:temp font_string_tmp
execute unless data storage pandamium:temp font_string_tmp[0] run data modify storage pandamium:text result.text set from storage pandamium:temp font_string_tmp
data remove storage pandamium:temp font_string_tmp

