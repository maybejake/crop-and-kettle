# Find the item_display representing the wine rack - the direction determines which number provider it will use to find the slot
execute positioned ~ ~ ~-0.51 as @e[type=minecraft:item_display,tag=cnk.wine_rack,distance=..0.1] at @s run return run function cnk:wine_rack/interact/direction/north
execute positioned ~ ~ ~0.51 as @e[type=minecraft:item_display,tag=cnk.wine_rack,distance=..0.1] at @s run return run function cnk:wine_rack/interact/direction/south
execute positioned ~-0.51 ~ ~ as @e[type=minecraft:item_display,tag=cnk.wine_rack,distance=..0.1] at @s run return run function cnk:wine_rack/interact/direction/west
execute positioned ~0.51 ~ ~ as @e[type=minecraft:item_display,tag=cnk.wine_rack,distance=..0.1] at @s run return run function cnk:wine_rack/interact/direction/east