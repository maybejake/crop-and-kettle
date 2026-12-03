# grab the player's UUID
function cnk:loot_table/to_data {loot_table:"cnk:technical/player_head"}
data modify storage cnk:temp database.UUID set from storage cnk:temp loot_table.output.components."minecraft:profile".id

# convert it to a string
function gu:convert with storage cnk:temp database

# store the string
data modify storage cnk:temp database.key set from storage gu:main out
