#> Loop: counts chars of each flat entry's .text, pops the head, recurses while entries remain.
# Guard: only entries WITH .text are counted (migrated old-format names may hold non-text leftovers).
execute unless data storage pandamium:temp namehome_len.list[0].text run return run data remove storage pandamium:temp namehome_len.list[0]
data modify storage pandamium:temp namehome_len.str set from storage pandamium:temp namehome_len.list[0].text
function pandamium:triggers/namehome/edit/count_string
scoreboard players operation <home.used> variable += <home.len> variable
data remove storage pandamium:temp namehome_len.list[0]
function pandamium:triggers/namehome/edit/sum_name_loop
