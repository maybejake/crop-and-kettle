playsound minecraft:block.wood.place block @a ~ ~ ~ 1 1

setblock ~ ~ ~ minecraft:crafter[orientation=up_north]{CustomName:{text:"\u0001",font:"cnk:gui"},lock:{items:"minecraft:barrier",components:{"minecraft:custom_data":{cnk:{lock:true}}}},components:{"minecraft:custom_data":{"cnk":{"wine_rack":true}}}} replace

data modify storage cnk:temp rotation set value 0
execute if score $rotation cnk.dummy matches 1350..1800 run data modify storage cnk:temp rotation set value 180
execute if score $rotation cnk.dummy matches -1800..-1350 run data modify storage cnk:temp rotation set value 180
execute if score $rotation cnk.dummy matches -1350..-450 run data modify storage cnk:temp rotation set value -90
execute if score $rotation cnk.dummy matches -450..450 run data modify storage cnk:temp rotation set value 0
execute if score $rotation cnk.dummy matches 450..1350 run data modify storage cnk:temp rotation set value 90

execute if data storage cnk:temp {rotation:180} run data modify storage cnk:temp direction set value "north"
execute if data storage cnk:temp {rotation:-90} run data modify storage cnk:temp direction set value "east"
execute if data storage cnk:temp {rotation:0} run data modify storage cnk:temp direction set value "south"
execute if data storage cnk:temp {rotation:90} run data modify storage cnk:temp direction set value "west"

function cnk:wine_rack/macro with storage cnk:temp
