advancement revoke @s only cnk:feast
advancement grant @s only cnk:visible/feast

scoreboard players add @s cnk.statistic.feasts_eaten 1

tag @s add cnk.feasting

#cornucopia effect
execute if entity @n[type=minecraft:item_display,predicate=cnk:feast_enhancer,distance=..16] run return run function cnk:feast/enhanced

#normal duration
effect give @s minecraft:saturation 3600 0 true
