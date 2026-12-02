scoreboard players set @s cnk.use_cooldown 5

execute unless items entity @s weapon.offhand * run return fail

advancement grant @s only cnk:visible/present

data remove storage cnk:temp gift_box
data modify storage cnk:temp gift_box.colors set from entity @s SelectedItem.components."minecraft:custom_model_data".colors
data modify storage cnk:temp gift_box.color set value 16777215
data modify storage cnk:temp gift_box.color set from entity @s SelectedItem.components."minecraft:dyed_color"
data modify storage cnk:temp gift_box.colors prepend from storage cnk:temp gift_box.color
data modify storage cnk:temp gift_box.item set from entity @s equipment.offhand

function cnk:loot_table/to_data {loot_table:"cnk:technical/player_head"}
data modify storage cnk:temp gift_box.name set from storage cnk:temp loot_table.output.components."minecraft:profile".name

item replace entity @s weapon.offhand with minecraft:air

function cnk:gift_box/macro with storage cnk:temp gift_box

playsound minecraft:item.bundle.insert neutral @a ~ ~ ~ 1 0.8

swing @s mainhand
