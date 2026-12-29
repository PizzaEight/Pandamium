function pandamium:triggers/mail/dialog/build_list/loop_logic with storage pandamium:templates macro.mail__entry
data remove storage pandamium:temp mail_ids[0]
scoreboard players add <mail.loop> variable 1
execute store result storage pandamium:templates macro.mail__entry.index int 1 run scoreboard players get <mail.loop> variable
execute if score <mail.loop> variable < <mail.page_count> variable if data storage pandamium:temp mail_ids[0] run function pandamium:triggers/mail/dialog/build_list/loop with storage pandamium:templates macro.mail__entry
