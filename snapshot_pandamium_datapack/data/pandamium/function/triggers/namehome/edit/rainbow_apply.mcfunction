#> Applies an item_font-style rainbow gradient to the LAST segment.
# Arguments: home
scoreboard players set <home.line_count> variable 0
$execute store result score <home.line_count> variable run data get storage pandamium.db.players:io selected.entry.data.homes.$(home).name
scoreboard players set <home.line_min> variable 2
execute if score <home.line_count> variable < <home.line_min> variable run return 0
# full-segment text read: concatenate every entry's .text
$data modify storage pandamium:temp namehome_text_call set value {home:$(home)}
function pandamium:triggers/namehome/edit/read_line_text with storage pandamium:temp namehome_text_call
data modify storage pandamium:temp namehome_grad.work set from storage pandamium:temp namehome_text
data remove storage pandamium:temp namehome_style
data modify storage pandamium:temp namehome_style set value {}
$execute if data storage pandamium.db.players:io selected.entry.data.homes.$(home).name[-1][0].bold run data modify storage pandamium:temp namehome_style.bold set value true
$execute if data storage pandamium.db.players:io selected.entry.data.homes.$(home).name[-1][0].italic run data modify storage pandamium:temp namehome_style.italic set value true
$execute if data storage pandamium.db.players:io selected.entry.data.homes.$(home).name[-1][0].underlined run data modify storage pandamium:temp namehome_style.underlined set value true
$execute if data storage pandamium.db.players:io selected.entry.data.homes.$(home).name[-1][0].strikethrough run data modify storage pandamium:temp namehome_style.strikethrough set value true
data modify storage pandamium:temp namehome_grad.out set value []
scoreboard players set <home.i> variable 0
execute store result score <home.max> variable run data get storage pandamium:temp namehome_grad.work
scoreboard players remove <home.max> variable 1
execute if score <home.max> variable matches ..-1 run scoreboard players set <home.max> variable 0
execute if score <home.max> variable matches 1.. run function pandamium:triggers/namehome/edit/rainbow_loop
$execute if score <home.max> variable matches 1.. run data modify storage pandamium:temp namehome_write set value {home:$(home)}
execute if score <home.max> variable matches 1.. run data modify storage pandamium:temp namehome_write.out set from storage pandamium:temp namehome_grad.out
execute if score <home.max> variable matches 1.. run function pandamium:triggers/namehome/edit/write_line_entries with storage pandamium:temp namehome_write
execute if score <home.max> variable matches 0 run function pandamium:triggers/namehome/edit/flatten_line with storage pandamium:temp namehome_line
$execute if score <home.max> variable matches 0 run data modify storage pandamium.db.players:io selected.entry.data.homes.$(home).name[-1][0].color set value "#FF007F"
data remove storage pandamium:temp namehome_grad
data remove storage pandamium:temp namehome_style
data remove storage pandamium:temp namehome_write
