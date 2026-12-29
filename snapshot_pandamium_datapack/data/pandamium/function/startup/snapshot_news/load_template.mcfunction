# Load-time template for the Snapshot News dialog (was dialog/new_snapshot_news.json).
# Stamped per-player at show time by triggers/help/dialog/show_snapshot_news
# (mirrors the Rewards Shop templates in startup/rewards_shop/load_pages).
data modify storage pandamium:snapshot_news news.dialog set value \
	{ \
	 "type": "minecraft:notice", \
	 "title": "Latest Snapshot News", \
	 "body": [ \
	  { \
	   "type": "minecraft:plain_message", \
	   "contents": [ \
	    "", \
	    { \
	     "text": "Deep Freeze Update", \
	     "bold": true \
	    }, \
	    { \
	     "text": "\n                                                                                                \n\n", \
	     "underlined": true \
	    }, \
	    { \
	     "bold": true, \
	     "underlined": true, \
	     "text": "Overview\n\n" \
	    }, \
	    "This drop adds a new cave biome, a new item, many new ice themed blocks, as well as a brand new zombie variant to the game!", \
	    { \
	     "text": "\n                                                                                                \n\n", \
	     "underlined": true \
	    }, \
	    { \
	     "bold": false, \
	     "underlined": false, \
	     "text": "    " \
	    }, \
	    { \
	     "bold": true, \
	     "underlined": true, \
	     "text": "New Features" \
	    } \
	   ], \
	   "width": 400 \
	  }, \
	  { \
	   "type": "minecraft:item", \
	   "item": { \
	    "id": "minecraft:packed_ice" \
	   }, \
	   "description": { \
	    "contents": [ \
	     { \
	      "bold": true, \
	      "underlined": true, \
	      "text": "Ice Caves" \
	     } \
	    ] \
	   }, \
	   "show_tooltip": false, \
	   "show_decoration": false \
	  }, \
	  { \
	   "type": "minecraft:plain_message", \
	   "contents": [ \
	    "Ice Caves are a new biome that generates under cold biomes.\nIt contains packed ice, icicles, ice crystals as well as brittle ice." \
	   ], \
	   "width": 400 \
	  }, \
	  { \
	   "type": "minecraft:item", \
	   "item": { \
	    "id": "minecraft:frostbite_spawn_egg" \
	   }, \
	   "description": { \
	    "contents": [ \
	     { \
	      "bold": true, \
	      "underlined": true, \
	      "text": "Frostbite Zombie" \
	     } \
	    ] \
	   }, \
	   "show_tooltip": false, \
	   "show_decoration": false \
	  }, \
	  { \
	   "type": "minecraft:plain_message", \
	   "contents": [ \
	    "Frostbites are a new icy variant of the zombie that spawns in cold biomes.\nWhen they hit players they apply a new freezing effect.\nFrostbites can also spawn holding Ice Balls, which they will throw." \
	   ], \
	   "width": 400 \
	  }, \
	  { \
	   "type": "minecraft:item", \
	   "item": { \
	    "id": "minecraft:ice_ball" \
	   }, \
	   "description": { \
	    "contents": [ \
	     { \
	      "bold": true, \
	      "underlined": true, \
	      "text": "Ice Balls" \
	     } \
	    ] \
	   }, \
	   "show_tooltip": false, \
	   "show_decoration": false \
	  }, \
	  { \
	   "type": "minecraft:plain_message", \
	   "contents": [ \
	    "Ice Balls drop from the new Frostbite mob and can be thrown like snowballs, dealing damage to players.\nThey can also be put in a brewing stand to create a new potion, which applies a freezing effect similar to Powder Snow." \
	   ], \
	   "width": 400 \
	  }, \
	  { \
	   "type": "minecraft:item", \
	   "item": { \
	    "id": "minecraft:snow_bricks" \
	   }, \
	   "description": { \
	    "contents": [ \
	     { \
	      "bold": true, \
	      "underlined": true, \
	      "text": "New Building Blocks" \
	     } \
	    ] \
	   }, \
	   "show_tooltip": false, \
	   "show_decoration": false \
	  }, \
	  { \
	   "type": "minecraft:plain_message", \
	   "contents": [ \
	    "The drop adds several new building blocks, including Packed Ice Bricks, Snow Bricks and new Calcite variants." \
	   ], \
	   "width": 400 \
	  }, \
	  { \
	   "type": "minecraft:item", \
	   "item": { \
	    "id": "minecraft:music_disc_flurry" \
	   }, \
	   "description": { \
	    "contents": [ \
	     { \
	      "bold": true, \
	      "underlined": true, \
	      "text": "Flurry Music Disc" \
	     } \
	    ] \
	   }, \
	   "show_tooltip": false, \
	   "show_decoration": false \
	  }, \
	  { \
	   "type": "minecraft:plain_message", \
	   "contents": [ \
	    "A new music disc called Flurry has been added." \
	   ], \
	   "width": 400 \
	  }, \
	  { \
	   "type": "minecraft:item", \
	   "item": { \
	    "id": "minecraft:jukebox" \
	   }, \
	   "description": { \
	    "contents": [ \
	     { \
	      "bold": true, \
	      "underlined": true, \
	      "text": "Jukebox Playlists" \
	     } \
	    ] \
	   }, \
	   "show_tooltip": false, \
	   "show_decoration": false \
	  }, \
	  { \
	   "type": "minecraft:plain_message", \
	   "contents": [ \
	    "Placing a Chest on top of a Jukebox allows it to automatically play through the music discs stored inside, creating playlists." \
	   ], \
	   "width": 400 \
	  }, \
	  { \
	   "type": "minecraft:item", \
	   "item": { \
	    "id": "minecraft:sulfur_cube_bucket" \
	   }, \
	   "description": { \
	    "contents": [ \
	     { \
	      "bold": true, \
	      "underlined": true, \
	      "text": "Cold Sulfur Cube" \
	     } \
	    ] \
	   }, \
	   "show_tooltip": false, \
	   "show_decoration": false \
	  }, \
	  { \
	   "type": "minecraft:plain_message", \
	   "contents": [ \
	    "A new Cold Sulfur Cube variant has been added that produces frosted ice when on water." \
	   ], \
	   "width": 400 \
	  } \
	 ], \
	 "pause": true, \
	 "action": { \
	  "label": "Cancel", \
	  "action": { \
	   "type": "minecraft:run_command", \
	   "command": "trigger help set -3100" \
	  } \
	 } \
	}
