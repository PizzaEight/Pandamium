# Builds the same offline name suffix, hover, and insertion used by get/display_name.
data modify storage pandamium:temp sender_display_name set value {text:"",extra:[{text:" (Offline)",color:"gray"}],hover_event:{action:"show_text",value:{text:"Shift+Click to insert User ID",color:"gray"}}}
data modify storage pandamium:temp sender_display_name.text set from storage pandamium:temp username
data modify storage pandamium:temp sender_display_name.insertion set string storage pandamium:templates macro.id.id
