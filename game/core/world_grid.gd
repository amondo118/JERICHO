class_name Grid extends Node

const GRID_SIZE =Vector2(16.0,16.0)

var occupied_squres: Array[Vector2]=[]

func to_global_footprint(pos:Vector2,footprint_offset) -> Array[Vector2]:
	var p=Vector2i(pos.snapped(GRID_SIZE))
	var out: Array[Vector2]=[]
	for f in footprint_offset:
		out.append(Vector2(p+f))
	return out

func is_occupied(squares:Array[Vector2]) -> bool:
	for s in squares:
		if occupied_squres.has(s):
			return true
	return false

func place(squares:Array[Vector2])->bool:
	if is_occupied(squares):
		return false
	occupied_squres.append_array(squares)
	return true
