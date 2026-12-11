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

@onready var SwordHB = $BasicAttackIndicator/Hitbos
#@onready var accuracy = $"../accuracy_temp_label"
@onready var BasicAttackIndicator = $BasicAttackIndicator

@export_category("Spells (debug testing)")
@export var Spell1: PackedScene
@export var Spell2: PackedScene


enum ANIMATION_STATES {IDLE, MOVE, MOVEFAIL}

var SpellDirection: String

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
	
	
	# WE NEED THESE LINES FOR LATER
	#Spell1 = Global.EquipedSpells[0]
	#Spell2 = Global.EquipedSpells[1]
	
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
					MoveSFX.play()
					move(dir)
					time_of_press = 0
					can_move = false
					UI.HitMissSprite.play("Hit")
					UI.Update_meter_value(7)
					CurrentState = ANIMATION_STATES.MOVE
					#accuracy.text = key
					return
				else:
					UI.HitMissSprite.play("Miss")
					UI.Update_meter_value(-20)
					time_of_press = 0
					CurrentState = ANIMATION_STATES.MOVEFAIL
					

func attack_aiming():
	var delta_pos = get_global_mouse_position() - global_position
	if abs(delta_pos.x) >= abs(delta_pos.y):
		if delta_pos.x >= 0:
			#print("Right!")
			SpellDirection = "Right"
			BasicAttackIndicator.position = (Vector2.RIGHT * TILE_SIZE) - Vector2(0, TILE_SIZE/2.0)
		else:
			#print("Left!")
			SpellDirection = "Left"
			BasicAttackIndicator.position = (Vector2.LEFT* TILE_SIZE) - Vector2(0, TILE_SIZE/2.0)
	else:
		if delta_pos.y >= 0:
			#print("Down!")
			SpellDirection = "Down"
			BasicAttackIndicator.position = (Vector2.DOWN * TILE_SIZE) - Vector2(0, TILE_SIZE/2.0)
		else:
			#print("Up!")
			SpellDirection = "Up"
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
	
	match Spell2:
		Global.Spells['Fire']:
			UI.Casette1 = Global.Cassettes["fire"]
		Global.Spells['Slash']:
			UI.Casette1 = Global.Cassettes["slash"]
		Global.Spells["Null"]:
			UI.Casette1 = Global.Cassettes["null"]
		Global.Spells["Rage"]:
			UI.Casette1 = Global.Cassettes['rage']
		Global.Spells["Wave"]:
			UI.Casette1 = Global.Cassettes['wave']
		Global.Spells["Tornado"]:
			UI.Casette1 = Global.Cassettes['tornado']
			
	match Spell1:
		Global.Spells['Fire']:
			UI.Casette2 = Global.Cassettes["fire"]
		Global.Spells['Slash']:
			UI.Casette2 = Global.Cassettes["slash"]
		Global.Spells["Null"]:
			UI.Casette2 = Global.Cassettes["null"]
		Global.Spells["Rage"]:
			UI.Casette2 = Global.Cassettes['rage']
		Global.Spells["Wave"]:
			UI.Casette2 = Global.Cassettes['wave']
		Global.Spells["Tornado"]:
			UI.Casette2 = Global.Cassettes['tornado']
	
	match Stance:
		0:
			BasicAttackIndicator.visible = false
		1:
			attack_aiming()
			BasicAttackIndicator.animation = "Sword"
			BasicAttackIndicator.visible = true
			BasicAttackIndicator.frame = int(Global.LoopProgress)
		2:
			attack_aiming()
			BasicAttackIndicator.animation = "Spell"
			BasicAttackIndicator.visible = true
			BasicAttackIndicator.frame = int(Global.LoopProgress)

		
		
	if Input.is_action_just_pressed("Spell"):
		if Stance == 0:
			Stance = 2
		elif Stance == 2:
			var Spell
			if Global.EquippedSpell == 1:
				Spell = Spell1.instantiate()
			else:
				Spell = Spell2.instantiate()
			Spell.global_position = position - Vector2(TILE_SIZE/2.0, TILE_SIZE/2.0)
			match SpellDirection:
				"Right":
					Spell.rotation = deg_to_rad(0.0)
				"Down":
					Spell.rotation = deg_to_rad(90.0)
				"Left":
					Spell.rotation = deg_to_rad(180.0)
				"Up":
					Spell.rotation = deg_to_rad(-90.0)
					
			if Global.MeterValue >= Spell.MeterCost:
				UI.Update_meter_value(-Spell.MeterCost)
				add_child(Spell)
			
			
			Stance = 0
		else: Stance = 2

		
	if Input.is_action_just_pressed("Attack"):
		if Stance == 0:
			Stance = 1
		elif Stance == 1:
			
			time_of_press += delta
			print(time_of_press)
			print("attack")
			SwordHB.visible = true
			BasicAttackIndicator.play("Slash")
			await get_tree().create_timer(0.1).timeout
			SwordHB.visible = false

			
			Stance = 0
			await BasicAttackIndicator.animation_finished
			BasicAttackIndicator.visible = false
		else: Stance = 1
			
			


	for key in inputs.keys():	
		if Input.is_action_pressed(key):
			time_of_press += delta
			#print(time_of_press)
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
	print("hd")

func _on_yowch_box_area_entered(area: Area2D) -> void:
	Camera.apply_shake()
	Global.HP -= area.get_parent().damage
