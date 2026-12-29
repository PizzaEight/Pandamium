# Cloud
particle cloud ~ ~3 ~ 0.5 0 0.5 0 25
particle cloud ~ ~3.3 ~ 0.4 0 0.4 0 25
#Lightning
execute if score <storm> variable matches 100.. if score <lightning_bolt> variable matches 1 rotated ~ 0 run function pandamium:impl/particles/custom_trails/misc/lightning_bolt_1
execute if score <storm> variable matches 100.. if score <lightning_bolt> variable matches 5 rotated ~ 0 run function pandamium:impl/particles/custom_trails/misc/lightning_bolt_2
execute if score <storm> variable matches 100.. if score <lightning_bolt> variable matches 9 rotated ~ 0 run function pandamium:impl/particles/custom_trails/misc/lightning_bolt_3