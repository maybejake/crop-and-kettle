data modify storage cnk:temp wine_rack.insert set from block -30000000 37 1608 Items[0]
$data modify storage cnk:temp wine_rack.insert.components."minecraft:custom_data".cnk.wine_rack.slot set value $(slot)b

execute as @p[tag=cnk.interact_wine_rack,distance=..20] at @s run function cnk:wine_rack/interact/as_player/insert

data modify entity @s item.components."minecraft:bundle_contents" append from storage cnk:temp wine_rack.insert
$data modify entity @s item.components."minecraft:custom_model_data".colors[$(slot)] set from storage cnk:temp wine_rack.insert.components."minecraft:custom_data".cnk.wine.color
$data modify entity @s item.components."minecraft:custom_model_data".flags[$(slot)] set value true

function cnk:wine_rack/update
