# Adds a gray, non-clickable key when the database has no matching player.
# Arguments: display
$data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.body[-1].contents append value {text:"[$(display)]",color:"gray"}
data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.body[-1].contents append value {text:" "}
