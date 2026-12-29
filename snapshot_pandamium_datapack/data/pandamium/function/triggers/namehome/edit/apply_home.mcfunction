#> Rebuilds the selected home's plain_name from its name segments, then saves.
# Called after every add/remove (cheap) so plain_name always matches the segments.
# Arguments: home
# flatten every segment's text into one string: iterate segments, join their entries' texts
data modify storage pandamium:temp namehome_plain.segments set value []
$execute if data storage pandamium.db.players:io selected.entry.data.homes.$(home).name[0] run data modify storage pandamium:temp namehome_plain.segments set from storage pandamium.db.players:io selected.entry.data.homes.$(home).name
data modify storage pandamium:temp namehome_plain.result set value []
function pandamium:triggers/namehome/edit/plain_segment_loop
# join all segment texts into one string
data modify storage do:io input set from storage pandamium:temp namehome_plain.result
function do:str/join
# alphanumeric + duplicate handling (same pipeline as try_name)
data modify storage do:io input set from storage do:io output
function do:str/alphanumeric
scoreboard players set <duplicate> variable 1
data modify storage pandamium:local functions."pandamium:triggers/namehome/*".plain_name set from storage do:io output
function pandamium:triggers/namehome/determine_duplicate with storage pandamium:local functions."pandamium:triggers/namehome/*"
$execute if score <duplicate> variable matches 0 run data modify storage pandamium.db.players:io selected.entry.data.homes.$(home).plain_name set from storage do:io output
$execute if score <duplicate> variable matches 1 run data modify storage pandamium:local functions."pandamium:triggers/namehome/*".home set value $(home)
execute if score <duplicate> variable matches 1 run function pandamium:triggers/namehome/write_duplicate with storage pandamium:local functions."pandamium:triggers/namehome/*"
# add or update personal trigger
$function pandamium:impl/database/cache/refresh_personal_home_trigger/main {home:$(home)}
data remove storage pandamium:temp namehome_plain
# save
function pandamium:utils/database/players/save
