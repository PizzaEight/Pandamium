# Counts entries in pandamium:temp mail_ids into <mail.total> variable while copying them
# reversed (newest to oldest) into pandamium:temp mail_ids_flipped.
scoreboard players add <mail.total> variable 1
data modify storage pandamium:temp flipped_entry set from storage pandamium:temp mail_ids[0]
data modify storage pandamium:temp mail_ids_flipped prepend from storage pandamium:temp flipped_entry
data remove storage pandamium:temp mail_ids[0]
# keep recursing while the original list still has entries
execute if data storage pandamium:temp mail_ids[0] run function pandamium:triggers/mail/dialog/build_list/count_entries/loop
# the deepest call finishes first: at depth 1 (i.e. no more entries), copy back
scoreboard players add <mail.count_depth> variable 1
execute if score <mail.count_depth> variable matches 1 run data modify storage pandamium:temp mail_ids set from storage pandamium:temp mail_ids_flipped
execute if score <mail.count_depth> variable matches 1 run data remove storage pandamium:temp mail_ids_flipped
execute if score <mail.count_depth> variable matches 1 run data remove storage pandamium:temp flipped_entry
