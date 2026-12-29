# Sets <is_guidebook> variable to 1 when the item in block 5 0 0 (pandamium:staff_world)
# is a book the Item Font trigger must not edit (the Pandamium guidebook or a written book
# with content), 0 otherwise. Expects block 5 0 0 to hold the held item copy.
scoreboard players set <is_guidebook> variable 0
# Any written book that still has its content (player-written books).
execute in pandamium:staff_world if items block 5 0 0 contents written_book[written_book_content] run scoreboard players set <is_guidebook> variable 1
# The Pandamium guidebook item is a written_book whose written_book_content has been
# stripped by pandamium:set_guidebook, so detect it by its custom data / tooltip marker.
execute in pandamium:staff_world if items block 5 0 0 contents written_book[custom_data~{pandamium:{id:"guidebook"}}] run scoreboard players set <is_guidebook> variable 1
execute in pandamium:staff_world if items block 5 0 0 contents written_book[custom_data~{pandamium:{guidebook:1b}}] run scoreboard players set <is_guidebook> variable 1
execute in pandamium:staff_world if items block 5 0 0 contents written_book[custom_data~{pandamium:{guidebook:{}}}] run scoreboard players set <is_guidebook> variable 1
execute in pandamium:staff_world if items block 5 0 0 contents written_book[written_book_content~{title:"Pandamium Guidebook"}] run scoreboard players set <is_guidebook> variable 1
execute in pandamium:staff_world if items block 5 0 0 contents written_book[written_book_content~{author:"",title:""},tooltip_display] run scoreboard players set <is_guidebook> variable 1
