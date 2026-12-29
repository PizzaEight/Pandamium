#> Appends the head entry's .text to namehome_plain.seg_texts, pops the head, recurses while entries remain.
# Lets plain_segment_loop flatten multi-entry (gradient/rainbow) segments: every char entry is collected.
execute if data storage pandamium:temp namehome_plain.seg_rest[0].text run data modify storage pandamium:temp namehome_plain.seg_texts append from storage pandamium:temp namehome_plain.seg_rest[0].text
execute if data storage pandamium:temp namehome_plain.seg_rest[0] run data remove storage pandamium:temp namehome_plain.seg_rest[0]
execute if data storage pandamium:temp namehome_plain.seg_rest[0] run function pandamium:triggers/namehome/edit/plain_entry_loop
