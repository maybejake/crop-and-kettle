$execute store result score $set_success cnk.dummy run data modify entity @s item.components."minecraft:custom_model_data".colors[$(index)] set from storage cnk:temp icing.color

execute if score $set_success cnk.dummy matches 0 run return fail
$execute align xyz positioned ~$(x) ~$(y) ~$(z) run particle minecraft:dust{color:$(color),scale:0.6} ~ ~ ~ 0.01 0.01 0.01 0.1 3
swing @p[tag=cnk.interact_specialty_cake,distance=..20] mainhand
playsound minecraft:block.honey_block.place block @a ~ ~ ~ 1 1.5
