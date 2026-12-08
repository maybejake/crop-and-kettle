# Used a Sprite on the wine rack, we can skip the face check and apply it
execute if score $used_item cnk.dummy matches 3 run return run function cnk:wine_rack/interact/sprite/use

# If it wasn't a sprite, it could be a bottle or an empty hand.
# Skip if this is not the face that was interacted with, otherwise get the slot from Iris's output
execute unless data storage cnk.iris:output TargetedFace{Direction:"NORTH"} run return fail
data modify storage cnk:temp wine_rack.slot set compute default integer cnk:wine_rack/slot_index_north

function cnk:wine_rack/interact/slot/get with storage cnk:temp wine_rack
execute if score $slot_filled cnk.dummy matches 0 if score $used_item cnk.dummy matches 2 run function cnk:wine_rack/interact/slot/insert with storage cnk:temp wine_rack
execute if score $slot_filled cnk.dummy matches 1 if score $used_item cnk.dummy matches 1 run function cnk:wine_rack/interact/slot/remove with storage cnk:temp wine_rack
