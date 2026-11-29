data modify storage cnk:temp icing.colors append from storage cnk:temp icing.color

scoreboard players remove $loops cnk.dummy 1
execute if score $loops cnk.dummy matches 1.. run function cnk:specialty_cake/icing/base_layer/loop
