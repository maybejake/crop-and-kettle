# Retrieve the item the player used, put its data in storage and add the slot information to it
data modify storage cnk:temp wine_rack.item set from block -30000000 37 1608 Items[0]
$data modify storage cnk:temp wine_rack.item.components."minecraft:custom_data".cnk.wine_rack.slot set value $(slot)b

execute as @p[tag=cnk.interact_wine_rack,distance=..20] at @s run function cnk:wine_rack/interact/as_player/insert

# Insert the item data into the wine rack
data modify entity @s item.components."minecraft:bundle_contents" append from storage cnk:temp wine_rack.item

function cnk:wine_rack/update
