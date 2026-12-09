extends CharacterBody2D
@onready var sprite = $sprite
@export var cooldown: Timer

@onready var MoveSFX = $Move
@onready var up = $DirectionChecker/Up
@onready var down = $DirectionChecker/Down
@onready var left = $DirectionChecker/Left
@onready var right = $DirectionChecker/Right

@export var UI: CanvasLayer
@export var Camera: Camera2D

@onready var accuracy = $"../accuracy_temp_label"
@onready var BasicAttackIndicator = $BasicAttackIndicator
enum ANIMATION_STATES {IDLE, MOVE, MOVEFAIL}
var Stance: int = 0
var CurrentState = ANIMATION_STATES.IDLE
var time_of_press = 0.0
const TILE_SIZE = 64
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
	await get_tree().process_frame
	cooldown.wait_time = Global.SecondsPerBeat / 1.25
	set_pos()

func _unhandled_input(event):
	for dir in inputs.keys():
		if event.is_action_pressed(dir):
			cooldown.start()
			for key in Global.hit_windows:
				var hit_val = Global.hit_windows[key]
				if time_of_press <= hit_val and can_move:
					#print("Hit window: ", time_of_press)
					MoveSFX.play()
					move(dir)
					time_of_press = 0
					can_move = false
					UI.HitMissSprite.play("Hit")
					CurrentState = ANIMATION_STATES.MOVE
					accuracy.text = key
					return
				else:
					#print("missed hit window: ", time_of_press)
					UI.HitMissSprite.play("Miss")
					time_of_press = 0
					CurrentState = ANIMATION_STATES.MOVEFAIL
					

func attack_aiming():
	var delta_pos = get_global_mouse_position() - global_position
	print(global_position)
	if abs(delta_pos.x) >= abs(delta_pos.y):
		if delta_pos.x >= 0:
			#print("Right!")
			BasicAttackIndicator.position = (Vector2.RIGHT * TILE_SIZE) - Vector2(0, TILE_SIZE/2.0)
		else:
			#print("Left!")
			BasicAttackIndicator.position = (Vector2.LEFT* TILE_SIZE) - Vector2(0, TILE_SIZE/2.0)
	else:
		if delta_pos.y >= 0:
			#print("Down!")
			BasicAttackIndicator.position = (Vector2.DOWN * TILE_SIZE) - Vector2(0, TILE_SIZE/2.0)
		else:
			#print("Up!")
			BasicAttackIndicator.position = (Vector2.UP * TILE_SIZE) - Vector2(0, TILE_SIZE/2.0)
				
				
func move(dir):
	if dir == "right":
		sprite.flip_h = 1
	else:
		sprite.flip_h = 0
	match dir:
		"up":
			if !up.is_colliding():
				position += inputs[dir] * TILE_SIZE
		"down":
			if !down.is_colliding():
				position += inputs[dir] * TILE_SIZE
		"left":
			if !left.is_colliding():
				position += inputs[dir] * TILE_SIZE
		"right":
			if !right.is_colliding():
				position += inputs[dir] * TILE_SIZE
				
func _physics_process(delta: float) -> void:
	
	match Stance:
		0:
			BasicAttackIndicator.visible = false
		1:
			BasicAttackIndicator.visible = true
			BasicAttackIndicator.frame = int(Global.LoopProgress)
	
	if Stance == 1:
		attack_aiming()
		
	if Input.is_action_just_pressed("Attack"):
		if Stance == 0:
			Stance = 1
		elif Stance == 1:
			
			print("attack")
			
			
			Stance = 0
	for key in inputs.keys():	
		if Input.is_action_pressed(key):
			time_of_press += delta
			print(time_of_press)
	Global.PlayerPos = global_position
	animations()

func animations():
	match CurrentState:
		ANIMATION_STATES.IDLE:
			if Stance == 0:
				sprite.animation = "idle"
				sprite.frame = int(Global.LoopProgress)
			else:
				sprite.animation = "IdleAttack"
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

func _on_yowch_box_area_entered(area: Area2D) -> void:
	Camera.apply_shake()
	Global.HP -= area.get_parent().damage
