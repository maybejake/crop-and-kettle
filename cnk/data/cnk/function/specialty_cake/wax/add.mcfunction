swing @p[tag=cnk.interact_specialty_cake,distance=..20] mainhand
item modify entity @p[gamemode=!creative,tag=cnk.interact_specialty_cake,distance=..20] weapon.mainhand {"type":"minecraft:set_count","count":-1,"add":true}

playsound minecraft:item.honeycomb.wax_on block @a ~ ~ ~ 1 1
playsound minecraft:block.wool.hit block @a ~ ~ ~ 1 1

particle minecraft:wax_on ~ ~0.375 ~ 0.3 0.1 0.3 0.1 50

item modify entity @s contents {type:"minecraft:set_components",components:{"minecraft:item_name":{"translate":"item.cnk.specialty_cake.waxed","fallback":"Waxed Specialty Cake"}}}
item modify entity @s contents {type:"minecraft:set_custom_data",tag:{cnk:{block:{waxed:true}}}}

tag @s add cnk.specialty_cake.waxed

advancement grant @p[tag=cnk.interact_specialty_cake,distance=..20] only cnk:visible/wax_cake
