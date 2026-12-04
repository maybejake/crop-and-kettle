execute unless score @s cnk.bites matches 1.. run function cnk:specialty_cake/break/drop with entity @s item

execute on passengers run kill @s
kill @s

playsound block.wool.break block @a ~ ~ ~ 1 2
particle minecraft:item{item:{id:"minecraft:player_head",components:{"minecraft:item_model":"cnk:specialty_cake"}}} ~ ~0.25 ~ 0.3 0.2 0.3 0.1 20
