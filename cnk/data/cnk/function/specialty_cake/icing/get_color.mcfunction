item replace block -30000000 37 1608 container.0 from entity @s weapon.mainhand

# default to white
data modify storage cnk:temp icing.color set value 16777215

data modify storage cnk:temp icing.color set from block -30000000 37 1608 Items[0].components."minecraft:dyed_color"
