# set version
execute store result score @s cnk.block_version run compute default integer cnk:block_version

# kill interactions
kill @e[type=minecraft:interaction,tag=cnk.wine_rack_interaction,distance=..0.5,limit=4]

# set correct data
data modify entity @s item.components."minecraft:item_model" set value "cnk:wine_rack"
data modify storage cnk:temp wine_rack.items set from entity @s item.components."minecraft:bundle_contents"
data modify entity @s item.components merge value {"minecraft:custom_model_data":{flags:[false,false,false,false],colors:[0,0,0,0]},"minecraft:bundle_contents":[]}

# remove the contents of the yellow shulker box so the insert function doesn't override what we set here
data remove block -30000000 37 1608 Items

# this is such a hack of the system
execute unless data storage cnk:temp wine_rack.items[0] run return fail
data modify storage cnk:temp wine_rack.insert set from storage cnk:temp wine_rack.items[0]
function cnk:wine_rack/interact/slot/insert with storage cnk:temp wine_rack.insert.components."minecraft:custom_data".cnk.wine_rack

execute unless data storage cnk:temp wine_rack.items[1] run return fail
data modify storage cnk:temp wine_rack.insert set from storage cnk:temp wine_rack.items[1]
function cnk:wine_rack/interact/slot/insert with storage cnk:temp wine_rack.insert.components."minecraft:custom_data".cnk.wine_rack

execute unless data storage cnk:temp wine_rack.items[2] run return fail
data modify storage cnk:temp wine_rack.insert set from storage cnk:temp wine_rack.items[2]
function cnk:wine_rack/interact/slot/insert with storage cnk:temp wine_rack.insert.components."minecraft:custom_data".cnk.wine_rack

execute unless data storage cnk:temp wine_rack.items[3] run return fail
data modify storage cnk:temp wine_rack.insert set from storage cnk:temp wine_rack.items[3]
function cnk:wine_rack/interact/slot/insert with storage cnk:temp wine_rack.insert.components."minecraft:custom_data".cnk.wine_rack
