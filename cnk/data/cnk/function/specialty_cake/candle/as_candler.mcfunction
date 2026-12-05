swing @s mainhand

function cnk:specialty_cake/candle/switch

item replace block -30000000 37 1608 container.0 from entity @s weapon.mainhand
data modify storage cnk:temp specialty_cake.candle set from block -30000000 37 1608 Items[0].id

item modify entity @s[gamemode=!creative] weapon.offhand {"type":"minecraft:set_count","count":-1,"add":true}
