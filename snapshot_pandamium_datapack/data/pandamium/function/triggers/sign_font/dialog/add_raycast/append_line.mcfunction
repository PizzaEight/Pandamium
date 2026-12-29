# Arguments: idx. Appends the typed text as a new line group on sign_add.messages[$(idx)], then flattens that slot to a single TextComponent.
$function pandamium:impl/font/segment/ensure {ns:"pandamium:temp",path:"sign_add.messages[$(idx)]"}
$execute if data storage pandamium:temp sign_add.messages[$(idx)][0] run data modify storage pandamium:temp sign_add.messages[$(idx)] append value [{}]
$execute if data storage pandamium:temp sign_add.messages[$(idx)][0] run data modify storage pandamium:temp sign_add.messages[$(idx)][-1][0] set from storage pandamium:temp sign_add.text
$function pandamium:impl/font/segment/normalize {ns:"pandamium:temp",path:"sign_add.messages[$(idx)]"}
$function pandamium:impl/font/segment/export {ns:"pandamium:temp",path:"sign_add.messages[$(idx)]"}
$data modify storage pandamium:temp sign_add.messages[$(idx)] set from storage pandamium:temp font_export