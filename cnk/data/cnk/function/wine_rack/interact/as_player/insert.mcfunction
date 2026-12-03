item replace block -30000000 37 1608 container.0 from entity @s weapon.mainhand
data modify storage cnk:temp wine_rack.insert set from block -30000000 37 1608 Items[0]

item replace entity @s[gamemode=!creative] weapon.mainhand with minecraft:air

swing @s mainhand
playsound minecraft:item.bottle.fill block @a ~ ~ ~ 1 1
