#> Sums text lengths of pandamium:temp namehome_entry.name into <home.used> variable.
# Flattens the nested [{...}] segment groups to a flat component list first.
scoreboard players set <home.used> variable 0
data modify storage pandamium:temp namehome_len.list set value []
execute if data storage pandamium:temp namehome_entry.name[0] run data modify storage pandamium:temp namehome_len.list append from storage pandamium:temp namehome_entry.name[][]
function pandamium:triggers/namehome/edit/sum_name_loop
