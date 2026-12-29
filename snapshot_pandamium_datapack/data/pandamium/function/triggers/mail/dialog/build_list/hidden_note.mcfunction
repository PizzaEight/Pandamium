# Builds the "Hidden N older entries" note with the number baked in as literal text
# (dialog body text cannot resolve score: components).
data modify storage pandamium:temp hidden_digits set value []
scoreboard players set <hidden_num> variable 0
scoreboard players operation <hidden_num> variable = <mail.hidden> variable
# special case: zero/one digit
execute if score <hidden_num> variable matches 0 run data modify storage pandamium:temp hidden_digits prepend value "0"
execute if score <hidden_num> variable matches 1.. run function pandamium:triggers/mail/dialog/build_list/hidden_note/digits
# assemble: "Hidden " + digits + " older entries"
data modify storage pandamium:temp hidden_note_wrapper set value {type:"minecraft:plain_message",contents:[{text:"Hidden ",color:"dark_gray",extra:[]}],width:400}
data modify storage pandamium:temp hidden_note_wrapper.contents[0].extra append from storage pandamium:temp hidden_digits
data modify storage pandamium:temp hidden_note_wrapper.contents[0].extra append value {text:" older entries",color:"dark_gray"}
data remove storage pandamium:temp hidden_digits
