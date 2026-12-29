# Builds a single online player entry for the Send Mail dialog v2.
# Runs for each online player via run_command_as_players_sorted_by_rank.
# Self is shown as a gray non-clickable row; other invalid/vanished players are skipped.
execute store result storage pandamium:templates macro.id.id int 1 run scoreboard players get @s id
execute if predicate pandamium:player/is_vanished unless score @a[tag=source,limit=1] staff_rank matches 2.. run return fail
execute if score @s id = <source_id> variable run return run function pandamium:triggers/mail/dialog/build_compose_v2/entry_self with storage pandamium:templates macro.id
execute unless score @s id matches 2.. run return run function pandamium:triggers/mail/dialog/build_compose_v2/entry_ineligible with storage pandamium:templates macro.id
function pandamium:triggers/mail/dialog/build_compose_v2/entry with storage pandamium:templates macro.id
