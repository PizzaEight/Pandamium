# Resolves one contents element, then visits the next element in the same body wrapper.
$data modify storage do:io input set from storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[$(id)].contents[$(content_index)]
function do:text/resolve
$data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[$(id)].contents[$(content_index)] set from storage do:io output
scoreboard players add <resolve_body.content_index> variable 1
execute store result storage pandamium:templates macro.mail__open.content_index int 1 run scoreboard players get <resolve_body.content_index> variable
$execute if data storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[$(id)].contents[$(content_index)] run function pandamium:triggers/mail/dialog/build_open/resolve_body/content_loop with storage pandamium:templates macro.mail__open
