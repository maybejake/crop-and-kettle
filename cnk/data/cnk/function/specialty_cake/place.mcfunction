playsound minecraft:block.wool.place block @a ~ ~ ~ 1 1

data modify storage cnk:temp rotation set value 0
execute if score $rotation cnk.dummy matches 1350..1800 run data modify storage cnk:temp rotation set value 180
execute if score $rotation cnk.dummy matches -1800..-1350 run data modify storage cnk:temp rotation set value 180
execute if score $rotation cnk.dummy matches -1350..-450 run data modify storage cnk:temp rotation set value -90
execute if score $rotation cnk.dummy matches -450..450 run data modify storage cnk:temp rotation set value 0
execute if score $rotation cnk.dummy matches 450..1350 run data modify storage cnk:temp rotation set value 90

data modify storage cnk:temp custom_model_data set value {colors:[],floats:[0],flags:[false]}

function cnk:specialty_cake/macro with storage cnk:temp
