extends CharacterBody2D
#var tile_size = 32
@onready var sprite = $sprite
var animation_state = "idle"
const SPEED = 100000
const JUMP_VELOCITY = -400.0
var input_dir
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		input_dir = Vector2.ZERO
		if Input.is_action_just_pressed("down"):
			input_dir = Vector2.DOWN
		elif Input.is_action_just_pressed("up"):
			input_dir = Vector2.UP
		elif Input.is_action_just_pressed("right"):
			input_dir = Vector2.RIGHT
		elif Input.is_action_just_pressed("left"):
			input_dir = Vector2.LEFT
		velocity = input_dir*SPEED*delta
		
	move_and_slide()
	animations()
	
#func move_false():
	#moving = false

func animations():
	sprite.play("idle")
