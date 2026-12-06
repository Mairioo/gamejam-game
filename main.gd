extends Node2D
var WIDTH
var HEIGHT

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	HEIGHT = get_viewport().size.x
	WIDTH = get_viewport().size.y
	
	print("height: ", HEIGHT, " ", "width: ", WIDTH)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
