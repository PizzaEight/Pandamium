particle minecraft:dust{color:[0.2f,0.196f,0.196f],scale:3f} ~ ~3.2 ~ .6 0.1 .6 0 5
particle minecraft:dust{color:[0.28f,0.06f,0.28f],scale:3f} ~ ~3.2 ~ .6 0.1 .6 0 20
execute if score <storm> variable matches 100.. if score <lightning_bolt> variable matches 1 rotated ~ 0 run function pandamium:impl/particles/custom_trails/misc/lightning_bolt_1
execute if score <storm> variable matches 100.. if score <lightning_bolt> variable matches 5 rotated ~ 0 run function pandamium:impl/particles/custom_trails/misc/lightning_bolt_2
execute if score <storm> variable matches 100.. if score <lightning_bolt> variable matches 9 rotated ~ 0 run function pandamium:impl/particles/custom_trails/misc/lightning_bolt_3
