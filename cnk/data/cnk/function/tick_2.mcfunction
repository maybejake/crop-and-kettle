schedule function cnk:tick_2 2t replace

execute store result score $gametime cnk.dummy run time query gametime

execute as @e[tag=!cnk.checked,type=minecraft:item] run function cnk:cleanup/main

execute as @e[predicate=cnk:blocks/always_ticking,type=minecraft:item_display] at @s run function cnk:blocks/ticking/always
execute as @e[predicate=cnk:blocks/air_base,type=minecraft:item_display] at @s run function cnk:blocks/ticking/air_base
execute as @e[predicate=cnk:blocks/barrier_base,type=minecraft:item_display] at @s run function cnk:blocks/ticking/barrier_base
execute as @e[predicate=cnk:blocks/wine_rack,type=minecraft:item_display] at @s run function cnk:wine_rack/break

execute as @e[predicate=cnk:blocks/tick,type=minecraft:item_display] at @s run function cnk:blocks
