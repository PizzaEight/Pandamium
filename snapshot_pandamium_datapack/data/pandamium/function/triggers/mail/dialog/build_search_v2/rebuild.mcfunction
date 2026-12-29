# Port of warp/players/search.mcfunction — rebuilds the search dialog with the stored prefix.
# Arguments (macro): search
$data modify storage pandamium:templates macro.search.search set value "$(search)"
execute if data storage pandamium.db.click_events:io selected.entry.data{action:"delete"} run data modify storage pandamium:templates macro.search.search set string storage pandamium:templates macro.search.search 0 -1
function pandamium:triggers/mail/dialog/build_search_v2 with storage pandamium:templates macro.search
