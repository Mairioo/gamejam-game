extends Camera2D


@export var RANDOM_SHAKE_STRENGTH: float = 30.0

@export var SHAKE_DECAY_RATE: float = 5.0

@onready var camera = self
@onready var rand = RandomNumberGenerator.new()

var shake_strength: float = 0.0

func _ready() -> void:
	rand.randomize()


func apply_shake() -> void:

	shake_strength = RANDOM_SHAKE_STRENGTH

func _process(delta: float) -> void:
	
	if Global.CameraOverriden:
		global_position = Global.Cameovveridepos
	else:
		position = Vector2(0, 0)
	shake_strength = lerp(shake_strength, 0.0, SHAKE_DECAY_RATE * delta)
	

	
	camera.offset = get_random_offset()

func get_random_offset() -> Vector2:
	return Vector2(
		rand.randf_range(-shake_strength, shake_strength),
		rand.randf_range(-shake_strength, shake_strength)
	)
