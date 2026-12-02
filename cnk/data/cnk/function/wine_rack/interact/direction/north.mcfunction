# TODO: apply sprite (don't check the face)

# Skip if this is not the face that was interacted with
execute unless data storage cnk.iris:output TargetedFace{Direction:"NORTH"} run return fail
# Get the slot from Iris's output
data modify storage cnk:temp slot set compute default integer cnk:wine_rack/slot_index_north

# DEBUG
function cnk:wine_rack/interact/print_slot with storage cnk:temp