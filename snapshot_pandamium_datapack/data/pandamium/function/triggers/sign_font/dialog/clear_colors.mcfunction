# Dialog [Clear] (Apply To row): strips text + shadow colours from the selected sign line, keeping
# text, styles and font. Builds the section-encoded score (-(field*1000+34)) on a temp score so
# sign_font.field is preserved, then runs the normal dialog raycast path like every other style button.
scoreboard players operation <clear_line> variable = @s sign_font.field
scoreboard players operation <clear_line> variable *= #1000 constant
scoreboard players add <clear_line> variable 34
scoreboard players operation @s sign_font = <clear_line> variable
scoreboard players operation @s sign_font *= #-1 constant
execute anchored eyes positioned ^ ^ ^ summon snowball run function pandamium:triggers/sign_font/as_raycast
