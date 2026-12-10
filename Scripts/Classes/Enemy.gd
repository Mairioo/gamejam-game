class_name GenericEnemy extends CharacterBody2D

var dead: bool = false
var indicatoroffset: Vector2
@export var HpBar: TextureProgressBar
@export var Camera: Camera2D

@export_category("Movement thiugndigsughs")
@export var BeatsPerMove: int = 4
@export var MovementRange: int = 1
@export_enum("Vertical", "Horizontal") var TargetingDirection = 1

@export_category("Visualssauhufahsuf")
@export var TargetSprite: Sprite2D
@export var Sprite: AnimatedSprite2D



@export_category("numberssss")
@export var net_worth: float = 1.5
@export var damage: int
@export var BaseHP: int = 100
var HP: int
@export var Hitbox: Area2D

const TILE_SIZE = 64

var Moveable: bool = false

var target_pos: Vector2 = Vector2(0, 0)

var BeatCountdown = BeatsPerMove

var Iframes: int = 60

func _ready() -> void:
	TargetSprite.position = position
	HpBar.max_value = BaseHP
	HP = BaseHP
	BeatCountdown = BeatsPerMove
	Global.beat.connect(countdown)

func countdown(position):
	BeatCountdown -= 1
	if BeatCountdown == 0:
		BeatCountdown = BeatsPerMove

func set_pos():
	global_position = global_position.snapped((Vector2.ONE * TILE_SIZE/2))
	#position -= Vector2.ONE * TILE_SIZE/2


func _process(_delta: float) -> void:
	set_pos()
	if HP > 0:
		if TargetSprite.visible and Iframes <= 0:
			Sprite.play("MoveReady")
		elif !TargetSprite.visible:
			Sprite.play("Idle")
		elif Iframes >= 0:
			Sprite.play("Hit")
	
	
	if HP <= 0:
		Sprite.play("Die")
		await Sprite.animation_finished
		queue_free()
		
		if not dead: Global.Money += net_worth + snapped(randf_range(-0.5, 0.5), 0.1)
		dead = true
	
	if Iframes >= 0:
		Iframes -= 1
	HpBar.value = HP
	if HP < BaseHP:
		HpBar.visible = true
	
	if len(Hitbox.get_overlapping_areas()) > 0:
		if Hitbox.get_overlapping_areas()[0].visible and Iframes <= 0:
			Iframes = 60
			Camera.apply_shake()
			HP -= Hitbox.get_overlapping_areas()[0].Damage

	
	TargetSprite.position = indicatoroffset * TILE_SIZE
	print(target_pos)
	if BeatCountdown == 1:
		TargetSprite.visible = true
		match TargetingDirection:
			0:
				if global_position.y > Global.PlayerPos.y:
					indicatoroffset = Vector2.UP
					target_pos = Vector2(position.x, position.y - (TILE_SIZE * MovementRange))
				elif global_position.y < Global.PlayerPos.y:
					indicatoroffset = Vector2.DOWN
					target_pos = Vector2(position.x, position.y + (TILE_SIZE * MovementRange))
				else:
					if global_position.x > Global.PlayerPos.x:
						indicatoroffset = Vector2.LEFT
						target_pos = Vector2(position.x - (TILE_SIZE * MovementRange), position.y)
					elif global_position.x < Global.PlayerPos.x:
						indicatoroffset = Vector2.RIGHT
						target_pos = Vector2(position.x + (TILE_SIZE * MovementRange), position.y)

			1:
				if global_position.x > Global.PlayerPos.x:
					indicatoroffset = Vector2.LEFT
					target_pos = Vector2(position.x - (TILE_SIZE * MovementRange), position.y)
				elif global_position.x < Global.PlayerPos.x:
					indicatoroffset = Vector2.RIGHT
					target_pos = Vector2(position.x + (TILE_SIZE * MovementRange), position.y)
				else:
					if global_position.y > Global.PlayerPos.y:
						indicatoroffset = Vector2.UP
						target_pos = Vector2(position.x, position.y - (TILE_SIZE * MovementRange))
					elif global_position.y < Global.PlayerPos.y:
						indicatoroffset = Vector2.DOWN
						target_pos = Vector2(position.x, position.y + (TILE_SIZE * MovementRange))

	else:
		TargetSprite.visible = false
		
	if BeatCountdown == BeatsPerMove:
		if Moveable:
			position = target_pos
			Moveable = false
	else:
		Moveable = true
	set_pos()
