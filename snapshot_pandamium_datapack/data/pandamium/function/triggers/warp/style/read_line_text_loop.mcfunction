# Appends the head entry's .text to warp_text_texts, pops the head, recurses while entries remain.
execute if data storage pandamium:temp warp_text_entries[0].text run data modify storage pandamium:temp warp_text_texts append from storage pandamium:temp warp_text_entries[0].text
execute if data storage pandamium:temp warp_text_entries[0] run data remove storage pandamium:temp warp_text_entries[0]
execute if data storage pandamium:temp warp_text_entries[0] run function pandamium:triggers/warp/style/read_line_text_loop