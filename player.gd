extends CharacterBody2D
@onready var sprite = $sprite
@export var UI: CanvasLayer
enum ANIMATION_STATES {IDLE, MOVE, MOVEFAIL}
var CurrentState = ANIMATION_STATES.IDLE

const TILE_SIZE = 64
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
	position = position.snapped((Vector2.ONE * TILE_SIZE))
	position -= Vector2.ONE * TILE_SIZE/2
	sprite.offset.y = -TILE_SIZE/2
func _ready() -> void:
	
	set_pos()

func _unhandled_input(event):
	for dir in inputs.keys():
		if event.is_action_pressed(dir):
			if Global.LoopProgress == 3.0 or Global.LoopProgress == 0.0:
				move(dir)
				UI.HitMissSprite.play("Hit")
				CurrentState = ANIMATION_STATES.MOVE
			else:
				UI.HitMissSprite.play("Miss")
				CurrentState = ANIMATION_STATES.MOVEFAIL

func move(dir):
	if dir == "right":
		sprite.flip_h = 1
	else:
		sprite.flip_h = 0
	position += inputs[dir] * TILE_SIZE

func _physics_process(_delta: float) -> void:
	Global.PlayerPos = global_position
	animations()

func animations():
	match CurrentState:
		ANIMATION_STATES.IDLE:
			sprite.animation = "idle"
			sprite.frame = int(Global.LoopProgress)
		ANIMATION_STATES.MOVE:
			sprite.play("Move")
			await sprite.animation_looped
			CurrentState = ANIMATION_STATES.IDLE
		ANIMATION_STATES.MOVEFAIL:
			sprite.play("MoveFail")
			await sprite.animation_looped
			CurrentState = ANIMATION_STATES.IDLE
