data modify storage cnk:temp icing.x set from storage cnk.iris:output TargetPosition.point[0]
data modify storage cnk:temp icing.y set from storage cnk.iris:output TargetPosition.point[1]
data modify storage cnk:temp icing.z set from storage cnk.iris:output TargetPosition.point[2]

execute if data storage cnk.iris:output TargetedFace{Direction:"UP"} run function cnk:specialty_cake/icing/single/faces/up
execute if data storage cnk.iris:output TargetedFace{Direction:"NORTH"} run function cnk:specialty_cake/icing/single/faces/north
execute if data storage cnk.iris:output TargetedFace{Direction:"EAST"} run function cnk:specialty_cake/icing/single/faces/east
execute if data storage cnk.iris:output TargetedFace{Direction:"SOUTH"} run function cnk:specialty_cake/icing/single/faces/south
execute if data storage cnk.iris:output TargetedFace{Direction:"WEST"} run function cnk:specialty_cake/icing/single/faces/west
