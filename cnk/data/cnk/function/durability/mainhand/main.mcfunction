data remove storage cnk:temp durability

# get data
item replace block -30000000 37 1608 container.0 from entity @s weapon.mainhand
data modify storage cnk:temp durability.item set from block -30000000 37 1608 Items[0]

# get damage
function cnk:durability/get_damage

# check if broken
execute if predicate cnk:broken run return run function cnk:durability/mainhand/break

# apply damage
function cnk:durability/mainhand/apply with storage cnk:temp durability
