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

var arrowinputs = {
	"arrow_up": Vector2.UP,
	"arrow_down": Vector2.DOWN,
	"arrow_left": Vector2.LEFT,
	"arrow_right": Vector2.RIGHT
}

func set_pos():
	position = position.snapped((Vector2.ONE * TILE_SIZE))
	position -= Vector2.ONE * TILE_SIZE/2
	sprite.offset.y = -TILE_SIZE/2
func _ready() -> void:
	await get_tree().process_frame
#	cooldown.wait_time = Global.SecondsPerBeat / 2
	#print(cooldown.wait_time)
	set_pos()

func _unhandled_input(event):
	for dir in inputs.keys():
		if event.is_action_pressed(dir):
			cooldown.start()
			for key in Global.hit_windows:
				var hit_val = Global.hit_windows[key]
				if time_of_press <= hit_val and can_move:
					print(hit_val)
					MoveSFX.play()
					move(dir)
					time_of_press = 0
					can_move = false
					UI.HitMissSprite.play("Hit")
					CurrentState = ANIMATION_STATES.MOVE
					accuracy.text = key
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
		for dir in arrowinputs.keys():
			if Input.is_action_just_pressed(dir):
				BasicAttackIndicator.position = (arrowinputs[dir] * TILE_SIZE) - Vector2(0, TILE_SIZE/2)
				
		if Input.is_action_just_pressed("Attack"):

			if BasicAttackIndicator.frame == 2 or BasicAttackIndicator.frame == 3: # MYRA CAN YOU MAKE THIS USE THE TIMING THINGIE YOU MADE I CANT FIGURE IT OUTTTT
				$BasicAttackIndicator/Hitbos.visible = true
				BasicAttackIndicator.play("Slash")
				await get_tree().create_timer(0.1).timeout
				Stance = 0
				
				$BasicAttackIndicator/Hitbos.visible = false
				await BasicAttackIndicator.animation_finished
				BasicAttackIndicator.play("Sword")
			else:
				#$BasicAttackIndicator/Hitbos.visible = true
				CurrentState = ANIMATION_STATES.MOVEFAIL
				await get_tree().create_timer(0.1).timeout
				Stance = 0
				#$BasicAttackIndicator/Hitbos.visible = false
			
	
	if Input.is_action_just_pressed("Attack"):
		if Stance == 0:
			Stance = 1
		else:
			Stance = 0
	if Input.is_action_pressed("down") or Input.is_action_just_pressed("up"):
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
