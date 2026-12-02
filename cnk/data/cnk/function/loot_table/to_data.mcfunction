data remove storage cnk:temp loot_table.output

$loot replace block -30000000 37 1608 container.0 loot $(loot_table)
data modify storage cnk:temp loot_table.output set from block -30000000 37 1608 Items[0]
data remove storage cnk:temp loot_table.output.Slot
