#> Shows the Name Home editor for the home in @s namehome.target (rebuild path).
# Loads the selected home entry from the io DB into pandamium:temp namehome_entry,
# then builds the dialog. The caller (edit_home / namehome logic) is responsible for
# having the right player loaded in io.
scoreboard players set @s namehome.mode 0
execute store result storage pandamium:temp home.owner int 1 run scoreboard players get @s id
execute store result storage pandamium:temp home.index int 1 run scoreboard players get @s namehome.target
# provide the macro argument ($(home)) for show_impl/build, which read it from this storage
execute store result storage pandamium:temp namehome_args.home int 1 run scoreboard players get @s namehome.target

function pandamium:triggers/namehome/edit/show_impl with storage pandamium:temp namehome_args
