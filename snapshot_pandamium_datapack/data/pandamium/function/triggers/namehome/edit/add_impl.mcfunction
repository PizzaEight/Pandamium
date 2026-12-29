#> Writes one plain name segment to the selected home as a single [{text:"..."}] group.
# No style/color keys are written here: styling is retroactive via style/color buttons.
# The name always starts with a leading "" (style-reset sentinel: never counted, never removed).
# Arguments: home, name
$execute unless data storage pandamium.db.players:io selected.entry.data.homes.$(home).name[0] run data modify storage pandamium.db.players:io selected.entry.data.homes.$(home).name set value [""]
$data modify storage pandamium.db.players:io selected.entry.data.homes.$(home).name append value [{text:"$(name)"}]
data remove storage pandamium:temp namehome_input
# keep plain_name in sync with the new segment (cheap)
$function pandamium:triggers/namehome/edit/apply_home {home:$(home)}
# mode persists across Add Line (rebuilds); staged gradient picks are one-shot and clear here
scoreboard players set @s namehome.grad1 0
scoreboard players set @s namehome.grad2 0
scoreboard players set @s namehome.grad_pick 0
function pandamium:triggers/namehome/edit/show
