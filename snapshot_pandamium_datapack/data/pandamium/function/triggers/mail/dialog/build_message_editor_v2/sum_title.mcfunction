# Counts characters in the selected mail's title into <mail_title_used> variable.
# Flattens first (via do:text/flatten) so nested/styled segments count by visible text, like warp/name.
scoreboard players set <mail_title_used> variable 0
scoreboard players set <warp.len> variable 0
data remove storage pandamium:temp warp_len.str
data remove storage do:io output
execute if data storage pandamium.db.mail:io selected.entry.data.title run data modify storage do:io input set from storage pandamium.db.mail:io selected.entry.data.title
execute if data storage pandamium.db.mail:io selected.entry.data.title run function do:text/flatten
execute if data storage do:io output run data modify storage pandamium:temp warp_len.str set from storage do:io output
execute if data storage pandamium:temp warp_len.str run function pandamium:triggers/warp/length/count_string
scoreboard players operation <mail_title_used> variable += <warp.len> variable
