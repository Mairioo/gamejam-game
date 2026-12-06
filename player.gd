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

func _ready() -> void:
	position = position.snapped(Vector2.ONE * TILE_SIZE)
	position += Vector2.ONE * TILE_SIZE/2

func _unhandled_input(event):
	for dir in inputs.keys():
		if event.is_action_pressed(dir):
			move(dir)

func move(dir):
	position += inputs[dir] * TILE_SIZE
func _physics_process(delta: float) -> void:
		#velocity += get_gravity() * delta
		#input_dir = Vector2.ZERO
		#if Input.is_action_just_pressed("down"):
			#input_dir = Vector2.DOWN
		#elif Input.is_action_just_pressed("up"):
			#input_dir = Vector2.UP
		#elif Input.is_action_just_pressed("right"):
			#input_dir = Vector2.RIGHT
		#elif Input.is_action_just_pressed("left"):
			#input_dir = Vector2.LEFT
		#velocity = input_dir*SPEED*delta
		
		#move_and_slide()
		animations()
func animations():
	sprite.play("idle")
