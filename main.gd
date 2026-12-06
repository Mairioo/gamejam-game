extends Node2D
#func _draw():
	#for x in range(0, get_viewport().size.x, 48):
		#draw_line(Vector2(x,0), Vector2(x, get_viewport().size.y),Color.from_rgba8(194, 67, 230, 255), 1.5)
	#for y in range(0, get_viewport().size.y, 48):
		#draw_line(Vector2(0, y), Vector2(get_viewport().size.x, y),Color.from_rgba8(75, 0, 0, 255), 2)
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
