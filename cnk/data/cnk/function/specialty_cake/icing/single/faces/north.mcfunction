data modify storage cnk:temp icing.index set compute default integer cnk:cake/north
execute if predicate cnk:cake/banned_index run return fail
data modify storage cnk:temp icing.index set compute default integer {type:"minecraft:add",inputs:["cnk:cake/side_fixer",196]}

function cnk:specialty_cake/icing/single/faces/set_color with storage cnk:temp icing
