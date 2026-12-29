# Chat flow: preselect the receiver and reopen the chat compose/selection menu (old behaviour).
execute store result score <receiver_id> variable run data get storage pandamium.db.click_events:io selected.entry.data.id
data modify storage pandamium:temp mail_compose_receiver_id set from storage pandamium.db.click_events:io selected.entry.data.id
data modify storage pandamium:temp mail_compose_receiver set from storage pandamium.db.click_events:io selected.entry.data.name
function pandamium:triggers/mail/dialog/build_compose
