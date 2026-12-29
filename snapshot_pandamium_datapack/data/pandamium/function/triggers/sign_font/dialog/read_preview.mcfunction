#> Re-reads the selected line's current text from the sign the executor is looking at into
#> pandamium:temp sign_font.preview_text (plus <preview_has>). Per-player: same logic
#> dialog/build uses, re-run at click time so another player's dialog build (same shared
#> temp) can't bleed into this player's edit.
data remove storage pandamium:temp sign_font.line_texts
data remove storage pandamium:temp sign_font.preview_text
scoreboard players set <sign_font.no_sign> variable 1
execute at @s anchored eyes positioned ^ ^ ^ summon snowball run function pandamium:triggers/sign_font/dialog/read_target

scoreboard players operation <sign_font.preview_index> variable = @s sign_font.field
scoreboard players remove <sign_font.preview_index> variable 1
execute store result storage pandamium:temp sign_font.preview_index int 1 run scoreboard players get <sign_font.preview_index> variable
execute if score @s sign_font.field matches 1..4 if score <sign_font.no_sign> variable matches 0 run function pandamium:triggers/sign_font/dialog/set_preview with storage pandamium:temp sign_font

# All Lines: only load shared text when every line of this side is exactly identical.
scoreboard players set <sign_font.diff> variable 0
execute if score @s sign_font.field matches 5 if score <sign_font.no_sign> variable matches 0 run function pandamium:triggers/sign_font/dialog/check_all_same
execute if score @s sign_font.field matches 5 if score <sign_font.all_same> variable matches 1 run scoreboard players set <sign_font.preview_index> variable 0
execute if score @s sign_font.field matches 5 if score <sign_font.all_same> variable matches 1 run execute store result storage pandamium:temp sign_font.preview_index int 1 run scoreboard players get <sign_font.preview_index> variable
execute if score @s sign_font.field matches 5 if score <sign_font.all_same> variable matches 1 if score <sign_font.no_sign> variable matches 0 run function pandamium:triggers/sign_font/dialog/set_preview with storage pandamium:temp sign_font

# Remember whether the selected sign line held real text.
scoreboard players set <preview_has> variable 0
execute if data storage pandamium:temp sign_font.preview_text run scoreboard players set <preview_has> variable 1
execute if score @s sign_font.field matches 1..4 if score <sign_font.no_sign> variable matches 0 unless data storage pandamium:temp sign_font.preview_text run data modify storage pandamium:temp sign_font.preview_text set value {text:"(this line is empty)",italic:true,color:"dark_gray"}
execute if score <sign_font.no_sign> variable matches 1 run data modify storage pandamium:temp sign_font.preview_text set value {text:"You are not looking at a sign",italic:true,color:"dark_gray"}