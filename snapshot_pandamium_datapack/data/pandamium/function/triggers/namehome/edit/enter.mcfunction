#> Fresh entry to the name editor from the homes edit dialog: reset color mode + staging.
# Rebuilds (show/add/remove/picks) keep the mode. Color mode resets to single (0) here.
# Opening the editor enables the internal-only namehome trigger for this session (its
# buttons run `trigger namehome set ...`); it is disabled again on editor exit, when
# triggers/homes/logic (code 1) resets namehome.target - see the gate in namehome/main.
scoreboard players enable @s namehome
scoreboard players set @s namehome.mode 0
scoreboard players set @s namehome.color_mode 0
scoreboard players set @s namehome.grad1 0
scoreboard players set @s namehome.grad2 0
scoreboard players set @s namehome.grad_pick 0
execute store result storage pandamium:temp home.owner int 1 run scoreboard players get @s id
execute store result storage pandamium:temp namehome_args.home int 1 run scoreboard players get @s namehome.target
function pandamium:triggers/namehome/edit/show_impl with storage pandamium:temp namehome_args
