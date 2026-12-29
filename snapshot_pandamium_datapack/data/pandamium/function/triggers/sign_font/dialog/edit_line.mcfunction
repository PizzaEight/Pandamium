# Arguments: i. Applies the current <style> to sign_messages[$(i)] via the line-segment model (warp name style).
$function pandamium:impl/font/segment/ensure {ns:"pandamium:temp",path:"sign_messages[$(i)]"}
$execute if score <style> variable matches 36 run return run function pandamium:triggers/sign_font/dialog/edit_line_remove {i:$(i)}
$function pandamium:impl/font/segment/unwrap {ns:"pandamium:temp",path:"sign_messages[$(i)]"}
data modify storage pandamium:temp text set from storage pandamium:temp font_segment.component
data modify storage pandamium:temp font_segment.text_before set from storage pandamium:temp text
execute in pandamium:staff_world run function pandamium:impl/font/apply_style/main
execute store success score <text_changed> variable run data modify storage pandamium:temp font_segment.text_before set from storage pandamium:temp text
data modify storage pandamium:temp font_segment.component set from storage pandamium:temp text
$function pandamium:impl/font/segment/rewrap {ns:"pandamium:temp",path:"sign_messages[$(i)]"}
$function pandamium:impl/font/segment/normalize {ns:"pandamium:temp",path:"sign_messages[$(i)]"}
execute if score <text_changed> variable matches 1 run scoreboard players add <lines_changed> variable 1