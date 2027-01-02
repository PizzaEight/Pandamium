# Remove scoreboard objectives for all aliases present before a reload wipes them.
# Arguments: none
data modify storage pandamium:temp cleanup_objectives set value {index:0}
function pandamium:impl/dynamic_triggers/cleanup_objectives/loop with storage pandamium:temp cleanup_objectives