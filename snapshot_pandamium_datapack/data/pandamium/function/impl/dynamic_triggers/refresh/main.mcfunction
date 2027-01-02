# Periodically cycle every existing dynamic alias objective so clients refresh
# their /trigger suggestion lists. This only refreshes aliases that already exist;
# it does not reconcile stale/missing aliases or rebuild macro data.
data modify storage pandamium:temp dynamic_refresh set value {index:0}
function pandamium:impl/dynamic_triggers/refresh/loop with storage pandamium:temp dynamic_refresh