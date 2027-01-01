# Copies the selected title/message and its last text component for preview and style edits.
scoreboard players set <mail_editor_target_is_extra> variable 0
data remove storage pandamium:temp mail_editor_component
data remove storage pandamium:temp mail_editor_target
execute if score @s mail_data.message_editor_field matches 0 if data storage pandamium.db.mail:io selected.entry.data.title run data modify storage pandamium:temp mail_editor_component set from storage pandamium.db.mail:io selected.entry.data.title
execute if score @s mail_data.message_editor_field matches 1 if data storage pandamium.db.mail:io selected.entry.data.message run data modify storage pandamium:temp mail_editor_component set from storage pandamium.db.mail:io selected.entry.data.message
execute if data storage pandamium:temp mail_editor_component{extra:[]} run data remove storage pandamium:temp mail_editor_component.extra
execute if data storage pandamium:temp mail_editor_component.extra[-1] run data modify storage pandamium:temp mail_editor_target set from storage pandamium:temp mail_editor_component.extra[-1]
execute if data storage pandamium:temp mail_editor_component.extra[-1] run scoreboard players set <mail_editor_target_is_extra> variable 1
execute unless score <mail_editor_target_is_extra> variable matches 1 if data storage pandamium:temp mail_editor_component run data modify storage pandamium:temp mail_editor_target set from storage pandamium:temp mail_editor_component
execute if data storage pandamium:temp mail_editor_target{text:""} unless data storage pandamium:temp mail_editor_target.extra[0] run data remove storage pandamium:temp mail_editor_target
