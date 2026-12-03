# this function updates player cookbook databases to use the new UUID format
execute unless score @s cnk.uid matches 1.. run return fail

execute store result storage cnk:temp database.uid int 1 run scoreboard players get @s cnk.uid

function cnk:cookbook/database/get_key
function cnk:cookbook/database/update/macro with storage cnk:temp database
