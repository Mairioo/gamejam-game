extends CharacterBody2D
@onready var sprite = $sprite
var animation_state = "idle"
const TILE_SIZE = 48
const SPEED = 100400
const JUMP_VELOCITY = -400.0
var input_dir
var inputs = {
	"up": Vector2.UP,
	"down": Vector2.DOWN,
	"left": Vector2.LEFT,
	"right": Vector2.RIGHT
}
func set_pos():
	position = position.snapped(Vector2.ONE * TILE_SIZE)
	position += Vector2.ONE * TILE_SIZE/2
func _ready() -> void:
	set_pos()

func _unhandled_input(event):
	for dir in inputs.keys():
		if event.is_action_pressed(dir):
			move(dir)

func move(dir):
	if dir == "right":
		sprite.flip_h = 1
	else:
		sprite.flip_h = 0
	position += inputs[dir] * TILE_SIZE
func _physics_process(_delta: float) -> void:
		animations()
func animations():
	sprite.play("idle")
