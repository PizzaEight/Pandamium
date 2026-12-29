# Resolves the online sender selector as one literal text component in that sender's context.
data modify storage do:io input set value {selector:"@s"}
function do:text/resolve
data modify storage pandamium:temp sender_display_name set from storage do:io output
