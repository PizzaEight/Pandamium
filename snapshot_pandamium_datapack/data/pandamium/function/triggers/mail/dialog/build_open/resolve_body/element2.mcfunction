# arguments: id — resolves contents[1] of one dialog body entry
$data modify storage do:io input set from storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[$(id)].contents[1]
function do:text/resolve
$data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[$(id)].contents[1] set from storage do:io output
