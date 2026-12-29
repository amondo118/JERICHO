class_name Footprint extends Component

const GRID_SIZE = Vector2(16.0,16.0)



var footprint_offset :Array[Vector2i]=[]
var footprint:Array[Vector2]=[]
var grid :Grid

func _init(entity_,footprint_,grid):
	super(entity_)
	footprint_offset=footprint_
	
func to_global_footprint(pos:Vector2) -> Array[Vector2]:
	var p=Vector2i(pos.snapped(GRID_SIZE))
	var out: Array[Vector2]=[]
	for f in footprint_offset:
		out.append(Vector2(p+f))
	return out

func can_place(pos:Vector2)->bool:
	if grid.is_occupied(to_global_footprint(pos)):
		return false
	return true

func try_place(pos:Vector2)->bool:
	if not can_place(pos):
		return false
	footprint.append_array(to_global_footprint(pos))
	grid.place(footprint)
	return true
