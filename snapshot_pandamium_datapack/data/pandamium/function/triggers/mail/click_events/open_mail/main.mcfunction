# Opens a mail from a stored click event. If the mail is an unsent draft owned by the
# player, open the prepare dialog v2 instead of the read view.
# data.mail_id holds the mail to open; @s mail is set to the open value for build_open.
execute store result score <mail_id> variable run data get storage pandamium.db.click_events:io selected.entry.data.mail_id
# load the mail to check whether it is a draft
execute store result storage pandamium:templates macro.mail_id.mail_id int 1 run scoreboard players get <mail_id> variable
function pandamium:utils/database/mail/load/from_mail_id with storage pandamium:templates macro.mail_id
execute if data storage pandamium.db.mail:io selected.entry{sent:0b,draft:1b} run return run function pandamium:triggers/mail/dialog/build_prepare_v2/reopen
# not a draft — open as a read dialog
scoreboard players set @s mail -2000000
scoreboard players operation @s mail -= <mail_id> variable
execute store result storage pandamium:templates macro.mail__open.id int 1 run scoreboard players get @s id
function pandamium:triggers/mail/dialog/build_open with storage pandamium:templates macro.mail__open
