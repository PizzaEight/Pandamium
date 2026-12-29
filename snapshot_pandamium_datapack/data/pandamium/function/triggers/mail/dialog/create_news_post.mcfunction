# Dialog-only News Feed creation. Chat still uses create_mail/main and its book flow.
execute if function pandamium:triggers/mail/check_if_mail_limited run return 0
execute if predicate pandamium:player/is_jailed run return run function pandamium:triggers/mail/dialog/show_error {message:"You cannot use this trigger in jail!",return_score:-50}
execute if entity @s[gamemode=spectator] run return run function pandamium:triggers/mail/dialog/show_error {message:"You cannot use this trigger in spectator mode!",return_score:-50}
# Create the unsent News Feed entry and open Prepare to Send immediately.
execute store result score <mail_id> variable run function pandamium:utils/database/mail/load_new
scoreboard players operation @s mail_data.message_editor_mail_id = <mail_id> variable
scoreboard players set @s mail_data.message_editor_mode 0
execute store result storage pandamium:templates macro.id.id int 1 run scoreboard players get @s id
function pandamium:utils/database/mail/modify/add_sender_from_id with storage pandamium:templates macro.id
data modify storage pandamium.db.mail:io selected.entry.receiver_type set value "news_feed"
function pandamium:utils/database/mail/save
scoreboard players operation <mail_id> variable = @s mail_data.message_editor_mail_id
function pandamium:triggers/mail/dialog/build_prepare_v2/reopen
