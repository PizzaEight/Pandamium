# resolve every text component in one dialog body entry in place; body index is $(id).
scoreboard players set <resolve_body.content_index> variable 0
execute store result storage pandamium:templates macro.mail__open.content_index int 1 run scoreboard players get <resolve_body.content_index> variable
function pandamium:triggers/mail/dialog/build_open/resolve_body/content_loop with storage pandamium:templates macro.mail__open
# next body entry
scoreboard players add <resolve_body.loop> variable 1
execute store result storage pandamium:templates macro.mail__open.id int 1 run scoreboard players get <resolve_body.loop> variable
$execute if data storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[$(id)] run function pandamium:triggers/mail/dialog/build_open/resolve_body/loop with storage pandamium:templates macro.mail__open
