execute store result score $wine_count cnk.dummy run data get entity @s item.components."minecraft:bundle_contents"
execute if score $wine_count cnk.dummy matches 0 run return fail

execute store result score $age_amount cnk.dummy run compute default integer {"type":"minecraft:div","left":"cnk:time/year_ticks","right":{"type":"minecraft:score",target:{type:"minecraft:fixed",name:"$wine_count"},score:"cnk.dummy"}}
execute if score $age_amount cnk.dummy matches 0 run return fail

advancement grant @p[tag=cnk.interact_wine_rack,distance=..20] only cnk:visible/spirit_sprite

data modify storage cnk:temp wine_rack.temp_contents set value []

execute if score $wine_count cnk.dummy matches 1.. run data modify storage cnk:temp wine_rack.current_item set from entity @s item.components."minecraft:bundle_contents"[0]
execute if score $wine_count cnk.dummy matches 1.. run function cnk:wine_rack/interact/sprite/age

execute if score $wine_count cnk.dummy matches 2.. run data modify storage cnk:temp wine_rack.current_item set from entity @s item.components."minecraft:bundle_contents"[1]
execute if score $wine_count cnk.dummy matches 2.. run function cnk:wine_rack/interact/sprite/age

execute if score $wine_count cnk.dummy matches 3.. run data modify storage cnk:temp wine_rack.current_item set from entity @s item.components."minecraft:bundle_contents"[2]
execute if score $wine_count cnk.dummy matches 3.. run function cnk:wine_rack/interact/sprite/age

execute if score $wine_count cnk.dummy matches 4.. run data modify storage cnk:temp wine_rack.current_item set from entity @s item.components."minecraft:bundle_contents"[3]
execute if score $wine_count cnk.dummy matches 4.. run function cnk:wine_rack/interact/sprite/age

data modify entity @s item.components."minecraft:bundle_contents" set from storage cnk:temp wine_rack.temp_contents

playsound cnk:item.spirit_sprite.use player @a ~ ~ ~ 1 1
playsound cnk:block.wine_rack.spirited player @a ~ ~ ~ 1 1

execute as @p[tag=cnk.interact_wine_rack,distance=..20] run item modify entity @s[gamemode=!creative] weapon.mainhand {"type":"minecraft:set_count","count":-1,"add":true}
scoreboard players add @p[tag=cnk.interact_wine_rack,distance=..20] cnk.statistic.sprites_used 1