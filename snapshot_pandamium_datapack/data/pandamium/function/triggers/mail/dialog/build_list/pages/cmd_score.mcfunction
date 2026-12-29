# Build a run_command payload from a numeric page trigger score.
$data modify storage pandamium:temp page_cmd set value "trigger mail set $(score)"
