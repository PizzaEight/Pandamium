#> Reads the full text of the LAST segment by concatenating every entry's .text.
# Arguments: home. Output: pandamium:temp namehome_text (string).
execute if data storage pandamium:temp namehome_text_entries run data remove storage pandamium:temp namehome_text_entries
$data modify storage pandamium:temp namehome_text_entries set from storage pandamium.db.players:io selected.entry.data.homes.$(home).name[-1]
data modify storage pandamium:temp namehome_text_texts set value []
function pandamium:triggers/namehome/edit/read_line_text_loop
data modify storage do:io input set from storage pandamium:temp namehome_text_texts
function do:str/join
data modify storage pandamium:temp namehome_text set from storage do:io output
execute if data storage pandamium:temp namehome_text_entries run data remove storage pandamium:temp namehome_text_entries
execute if data storage pandamium:temp namehome_text_texts run data remove storage pandamium:temp namehome_text_texts
