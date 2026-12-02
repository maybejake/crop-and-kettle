playsound minecraft:block.wood.place block @a ~ ~ ~ 1 1

execute if score $rotation cnk.dummy matches 1350..1800 align xyz positioned ~0.5 ~0.5 ~0.5 run data merge storage cnk:temp {rotation: 180, orientation: "north_up"}
execute if score $rotation cnk.dummy matches -1800..-1350 align xyz positioned ~0.5 ~0.5 ~0.5 run data merge storage cnk:temp {rotation: 180, orientation: "north_up"}
execute if score $rotation cnk.dummy matches -1350..-450 align xyz positioned ~0.5 ~0.5 ~0.5 run data merge storage cnk:temp {rotation: -90, orientation: "east_up"}
execute if score $rotation cnk.dummy matches -450..450 align xyz positioned ~0.5 ~0.5 ~0.5 run data merge storage cnk:temp {rotation: 0, orientation: "south_up"}
execute if score $rotation cnk.dummy matches 450..1350 align xyz positioned ~0.5 ~0.5 ~0.5 run data merge storage cnk:temp {rotation: 90, orientation: "west_up"}

function cnk:wine_rack/macro with storage cnk:temp