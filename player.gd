extends CharacterBody2D
@onready var sprite = $sprite
@onready var cooldown = $"../cooldown"
@export var UI: CanvasLayer
@onready var accuracy = $"../accuracy_temp_label"
enum ANIMATION_STATES {IDLE, MOVE, MOVEFAIL}
var CurrentState = ANIMATION_STATES.IDLE
var time_of_press = 0.0
const TILE_SIZE = 64
const SPEED = 100400
const JUMP_VELOCITY = -400.0
var input_dir
var can_move = true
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
	cooldown.wait_time = Global.SecondsPerBeat / 2
	print(cooldown.wait_time)
	set_pos()

func _unhandled_input(event):
	for dir in inputs.keys():
		if event.is_action_pressed(dir):
			cooldown.start()
			for key in Global.hit_windows:
				var hit_val = Global.hit_windows[key]
				if time_of_press <= hit_val and can_move:
					move(dir)
					time_of_press = 0
					can_move = false
					UI.HitMissSprite.play("Hit")
					CurrentState = ANIMATION_STATES.MOVE
					accuracy.text = key
					print(key)
					return
				else:
					UI.HitMissSprite.play("Miss")
					time_of_press = 0
					CurrentState = ANIMATION_STATES.MOVEFAIL

func move(dir):
	if dir == "right":
		sprite.flip_h = 1
	else:
		sprite.flip_h = 0
	position += inputs[dir] * TILE_SIZE
func _physics_process(delta: float) -> void:
	if Input.is_action_pressed("down") or Input.is_action_just_pressed("up"):
		time_of_press += delta
		print(time_of_press)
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
			
func _on_cooldown_timeout() -> void:
	can_move = true
