execute align xyz positioned ~0.5 ~ ~0.5 if entity @e[type=minecraft:item_display,tag=smithed.block,distance=..0.5,limit=1] run return run function cnk:specialty_cake/break/drop with storage cnk:temp block.data

playsound minecraft:block.wool.place block @a ~ ~ ~ 1 1

data modify storage cnk:temp block.data.tags set value ["cnk.specialty_cake","cnk.block","smithed.block","smithed.entity","smithed.strict"]
execute if data storage cnk:temp block.data.components."minecraft:custom_model_data"{flags:[true]} run data modify storage cnk:temp block.data.tags append value "cnk.specialty_cake.iced"
execute if data storage cnk:temp block.data.components."minecraft:custom_data".cnk.block{waxed:true} run data modify storage cnk:temp block.data.tags append value "cnk.specialty_cake.waxed"

function cnk:specialty_cake/macro with storage cnk:temp block.data
