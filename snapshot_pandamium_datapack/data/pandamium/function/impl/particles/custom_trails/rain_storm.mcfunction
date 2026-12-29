#Rainfall
particle minecraft:dust{color:[0.514f,0.490f,0.490f],scale:3f} ~ ~3.2 ~ .6 .1 .6 0 25
#clouds
execute if score <storm> variable matches 100.. if score <lightning_bolt> variable matches 1 rotated ~ 0 run function pandamium:impl/particles/custom_trails/misc/lightning_bolt_1
execute if score <storm> variable matches 100.. if score <lightning_bolt> variable matches 5 rotated ~ 0 run function pandamium:impl/particles/custom_trails/misc/lightning_bolt_2
execute if score <storm> variable matches 100.. if score <lightning_bolt> variable matches 9 rotated ~ 0 run function pandamium:impl/particles/custom_trails/misc/lightning_bolt_3