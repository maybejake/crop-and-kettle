execute align xyz positioned ~0.5 ~ ~0.5 if entity @e[type=minecraft:item_display,tag=smithed.block,distance=..0.5,limit=1] run return run function cnk:picnic_basket/break/macro with storage cnk:temp block.data

data modify storage cnk:temp components set from storage cnk:temp block.data.components
data modify storage cnk:temp components."minecraft:item_name" merge value {"translate":"item.cnk.picnic_basket","fallback":"Picnic Basket"}
data modify storage cnk:temp components."minecraft:custom_data"."$jade:stack" set value {"id":"cnk:picnic_basket"}

playsound block.bamboo.place block @a ~ ~ ~ 1 1.5

data modify storage cnk:temp rotation set value 0
execute store result storage cnk:temp rotation int 0.1 run scoreboard players get $rotation cnk.dummy

function cnk:picnic_basket/macro with storage cnk:temp
