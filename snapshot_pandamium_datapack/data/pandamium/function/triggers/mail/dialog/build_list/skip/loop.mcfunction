# Skips one entry per call; <mail.skip> counts up to <mail.drop>.
data remove storage pandamium:temp mail_ids[0]
scoreboard players add <mail.skip> variable 1
execute if score <mail.skip> variable < <mail.drop> variable if data storage pandamium:temp mail_ids[0] run function pandamium:triggers/mail/dialog/build_list/skip/loop
