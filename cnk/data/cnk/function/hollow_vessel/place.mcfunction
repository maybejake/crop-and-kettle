execute align xyz positioned ~0.5 ~ ~0.5 if entity @e[type=minecraft:item_display,tag=smithed.block,distance=..0.5,limit=1] run return run loot spawn ~ ~ ~ loot cnk:zzz_secret/hollow_vessel

playsound minecraft:block.glass.place block @a ~ ~ ~ 1 1.3

data modify storage cnk:temp rotation set value 0
execute store result storage cnk:temp rotation int 0.1 run scoreboard players get $rotation cnk.dummy

function cnk:hollow_vessel/macro with storage cnk:temp
