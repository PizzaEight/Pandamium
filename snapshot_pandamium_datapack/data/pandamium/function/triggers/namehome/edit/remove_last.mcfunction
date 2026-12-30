#> Removes the last home name segment (routed from the confirm dialog).
# ensure the player's entry is in io (a previous action's save may have cleared it)
execute run function pandamium:utils/database/players/load/self
execute store result storage pandamium:temp namehome_args.home int 1 run scoreboard players get @s namehome.target
function pandamium:triggers/namehome/edit/remove_last_impl with storage pandamium:temp namehome_args
