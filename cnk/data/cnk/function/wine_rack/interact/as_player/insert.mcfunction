function cnk:loot_table/to_data {loot_table:"cnk:technical/get_slot/mainhand"}
data modify storage cnk:temp wine_rack.insert set from storage cnk:temp loot_table.output

item replace entity @s[gamemode=!creative] weapon.mainhand with minecraft:air

swing @s mainhand
playsound minecraft:item.bottle.fill block @a ~ ~ ~ 1 1
