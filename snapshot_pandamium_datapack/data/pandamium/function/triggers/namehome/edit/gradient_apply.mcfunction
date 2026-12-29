#> Applies the staged gradient (namehome.grad1/grad2) to the LAST segment (item_font style).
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
function pandamium:triggers/namehome/edit/gradient_resolve
data modify storage pandamium:temp namehome_grad.out set value []
scoreboard players set <home.i> variable 0
execute store result score <home.max> variable run data get storage pandamium:temp namehome_grad.work
scoreboard players remove <home.max> variable 1
execute if score <home.max> variable matches ..-1 run scoreboard players set <home.max> variable 0
function pandamium:triggers/namehome/edit/gradient_loop
# single-target write-back: reset segment, then append entries one at a time
$data modify storage pandamium:temp namehome_write set value {home:$(home)}
data modify storage pandamium:temp namehome_write.out set from storage pandamium:temp namehome_grad.out
function pandamium:triggers/namehome/edit/write_line_entries with storage pandamium:temp namehome_write
data remove storage pandamium:temp namehome_grad
data remove storage pandamium:temp namehome_style
data remove storage pandamium:temp namehome_write
