#> Appends one segment's flattened text to namehome_plain.result, recurses on the tail.
# Iterates ALL of the segment's entries (gradient/rainbow lines are one entry per char), joining each .text.
execute unless data storage pandamium:temp namehome_plain.segments[1] run return 0
data modify storage pandamium:temp namehome_plain.seg_rest set from storage pandamium:temp namehome_plain.segments[1]
data modify storage pandamium:temp namehome_plain.seg_texts set value []
function pandamium:triggers/namehome/edit/plain_entry_loop
data modify storage do:io input set from storage pandamium:temp namehome_plain.seg_texts
function do:str/join
data modify storage pandamium:temp namehome_plain.result append from storage do:io output
data remove storage pandamium:temp namehome_plain.segments[1]
data remove storage pandamium:temp namehome_plain.seg_rest
data remove storage pandamium:temp namehome_plain.seg_texts
function pandamium:triggers/namehome/edit/plain_segment_loop
