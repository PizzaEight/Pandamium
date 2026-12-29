# Expires prior Add Players buttons owned by the player rebuilding the dialog.
# Arguments: id
$data modify storage pandamium.db.click_events:data {entries[{trigger:"warp",owner:{id:$(id)}}]}.entries[{trigger:"warp",owner:{id:$(id)}}].expired set value 1b
