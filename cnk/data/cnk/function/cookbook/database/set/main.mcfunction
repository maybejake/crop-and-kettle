$data modify storage cnk:temp database.flag set value $(flag)

function cnk:cookbook/database/get_key
function cnk:cookbook/database/set/macro with storage cnk:temp database

#reset previous/next incomplete recipe scores to force recalculate
scoreboard players reset @s cnk.previous_incomplete_recipe
scoreboard players reset @s cnk.next_incomplete_recipe
