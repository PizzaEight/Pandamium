# Arguments: trigger_id, idx. Sums the selected line's characters into <segment.used> and stages the shadow label source.
$function pandamium:impl/font/segment/sum {ns:"pandamium:temp",path:"$(trigger_id).line_texts[$(idx)]"}
data remove storage pandamium:temp font_dialog.shadow_source
$execute if data storage pandamium:temp $(trigger_id).line_texts[$(idx)][0] run data modify storage pandamium:temp font_dialog.shadow_source set from storage pandamium:temp $(trigger_id).line_texts[$(idx)][-1][0]
$execute unless data storage pandamium:temp $(trigger_id).line_texts[$(idx)][0] run data modify storage pandamium:temp font_dialog.shadow_source set from storage pandamium:temp $(trigger_id).preview_text