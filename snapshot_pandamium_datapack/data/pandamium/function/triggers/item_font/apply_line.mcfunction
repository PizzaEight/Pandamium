# Applies the current <style> to pandamium:temp font_line via unwrap/apply/rewrap; sets <text_changed>.
function pandamium:impl/font/segment/unwrap {ns:"pandamium:temp",path:"font_line"}
data modify storage pandamium:temp text set from storage pandamium:temp font_segment.component
data modify storage pandamium:temp font_segment.text_before set from storage pandamium:temp text
scoreboard players set <returned> variable 0
function pandamium:impl/font/apply_style/main
execute store success score <text_changed> variable run data modify storage pandamium:temp font_segment.text_before set from storage pandamium:temp text
data modify storage pandamium:temp font_segment.component set from storage pandamium:temp text
function pandamium:impl/font/segment/rewrap {ns:"pandamium:temp",path:"font_line"}