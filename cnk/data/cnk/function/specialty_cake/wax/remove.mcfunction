swing @p[tag=cnk.interact_specialty_cake,distance=..20] mainhand
execute as @p[tag=cnk.interact_specialty_cake,distance=..20] at @s[gamemode=!creative] run function cnk:durability/mainhand/main

playsound minecraft:item.axe.wax_off block @a ~ ~ ~ 1 1
playsound minecraft:block.wool.hit block @a ~ ~ ~ 1 1

particle minecraft:wax_off ~ ~0.375 ~ 0.3 0.1 0.3 0.1 50

item modify entity @s contents {type:"minecraft:set_components",components:{"minecraft:item_name":{"translate":"item.cnk.specialty_cake","fallback":"Specialty Cake"}}}
item modify entity @s contents {type:"minecraft:set_custom_data",tag:{cnk:{block:{waxed:false}}}}

tag @s remove cnk.specialty_cake.waxed
