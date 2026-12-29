# Extracts one decimal digit of <hidden_num> variable (least significant first) as a string
# and prepends it to pandamium:temp hidden_digits, then recurses until the number is 0.
scoreboard players operation <hidden_digit> variable = <hidden_num> variable
scoreboard players operation <hidden_digit> variable %= #10 constant
scoreboard players operation <hidden_num> variable /= #10 constant
# map digit 0..9 to a literal string component via chained compares
execute if score <hidden_digit> variable matches 0 run data modify storage pandamium:temp hidden_digit_str set value "0"
execute if score <hidden_digit> variable matches 1 run data modify storage pandamium:temp hidden_digit_str set value "1"
execute if score <hidden_digit> variable matches 2 run data modify storage pandamium:temp hidden_digit_str set value "2"
execute if score <hidden_digit> variable matches 3 run data modify storage pandamium:temp hidden_digit_str set value "3"
execute if score <hidden_digit> variable matches 4 run data modify storage pandamium:temp hidden_digit_str set value "4"
execute if score <hidden_digit> variable matches 5 run data modify storage pandamium:temp hidden_digit_str set value "5"
execute if score <hidden_digit> variable matches 6 run data modify storage pandamium:temp hidden_digit_str set value "6"
execute if score <hidden_digit> variable matches 7 run data modify storage pandamium:temp hidden_digit_str set value "7"
execute if score <hidden_digit> variable matches 8 run data modify storage pandamium:temp hidden_digit_str set value "8"
execute if score <hidden_digit> variable matches 9 run data modify storage pandamium:temp hidden_digit_str set value "9"
data modify storage pandamium:temp hidden_digits prepend from storage pandamium:temp hidden_digit_str
# continue while more digits remain
execute if score <hidden_num> variable matches 1.. run function pandamium:triggers/mail/dialog/build_list/hidden_note/digits
