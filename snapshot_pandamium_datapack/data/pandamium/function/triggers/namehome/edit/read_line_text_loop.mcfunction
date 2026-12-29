#> Appends the head entry's .text to namehome_text_texts, pops the head, recurses while entries remain.
execute if data storage pandamium:temp namehome_text_entries[0].text run data modify storage pandamium:temp namehome_text_texts append from storage pandamium:temp namehome_text_entries[0].text
execute if data storage pandamium:temp namehome_text_entries[0] run data remove storage pandamium:temp namehome_text_entries[0]
execute if data storage pandamium:temp namehome_text_entries[0] run function pandamium:triggers/namehome/edit/read_line_text_loop
