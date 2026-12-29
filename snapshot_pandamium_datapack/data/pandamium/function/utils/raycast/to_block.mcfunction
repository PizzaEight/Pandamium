execute if entity @s[type=!snowball,type=!marker] run return 0
function pandamium:impl/raycast/pre
execute summon marker run function pandamium:impl/raycast/to_block/main
function pandamium:impl/raycast/post
# Only move the snowball to the hit position when the ray actually hit something;
# on a miss the (now cleared) position would otherwise leave it wherever it started.
execute if score <hit> variable matches 1 run data modify entity @s Pos set from storage pandamium:temp position
return 1
