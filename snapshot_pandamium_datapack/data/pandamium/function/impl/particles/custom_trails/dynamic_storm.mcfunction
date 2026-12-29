# Normal Clouds
execute if score <storm> variable matches 0..500 run particle cloud ~ ~3 ~ 0.5 0 0.5 0 25
execute if score <storm> variable matches 0..500 run particle cloud ~ ~3.3 ~ 0.4 0 0.4 0 25
# Rain
execute if score <storm> variable matches 500.. if score <storm_type> variable matches 0..2 run particle falling_water ~ ~3 ~ .5 0.2 .5 0 8
# Snow
execute if score <storm> variable matches 500.. if score <storm_type> variable matches 3 run particle minecraft:snowflake ~ ~3.2 ~ 0.5 0 0.5 0 2
# Storm clouds
execute if score <storm> variable matches 500..749 if score <storm_type> variable matches 0..2 run particle minecraft:dust{color:[0.514f,0.490f,0.490f],scale:3f} ~ ~3.2 ~ .6 .1 .6 0 25
execute if score <storm> variable matches 500..749 if score <storm_type> variable matches 3 run particle minecraft:dust{color:[0.976f,0.988f,1.000f],scale:3f} ~ ~3.2 ~ .5 0.1 .5 0 25
execute if score <storm> variable matches 750..999 if score <storm_type> variable matches 0..2 run particle minecraft:dust{color:[0.294f,0.286f,0.286f],scale:3f} ~ ~3.2 ~ .6 .1 .6 0 25
execute if score <storm> variable matches 750..999 if score <storm_type> variable matches 3 run particle minecraft:dust{color:[0.514f,0.490f,0.490f],scale:3f} ~ ~3.2 ~ .6 .1 .6 0 25
execute if score <storm> variable matches 1000.. run particle minecraft:dust{color:[0.200f,0.196f,0.196f],scale:3f} ~ ~3.2 ~ .6 .2 .6 0 25
