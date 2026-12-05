# Set the block version
execute store result score @s cnk.block_version run compute default integer cnk:block_version

# Kill the interactions
kill @e[type=minecraft:interaction,tag=cnk.wine_rack_interaction,distance=..0.5,limit=4]

# Update the model
data modify entity @s item.components."minecraft:item_model" set value "cnk:wine_rack"
function cnk:wine_rack/update