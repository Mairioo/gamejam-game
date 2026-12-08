class_name GenericEnemy extends CharacterBody2D

@export_category("Movement thiugndigsughs")
@export var BeatsPerMove: int = 4
@export var MovementRange: int = 1
@export_enum("Vertical", "Horizontal") var TargetingDirection = 1

@export_category("Visualssauhufahsuf")
@export var TargetSprite: Sprite2D

@export_category("numberssss")
@export var damage: int

const TILE_SIZE = 64

var Moveable: bool = false

var target_pos: Vector2 = Vector2(0, 0)

var BeatCountdown = BeatsPerMove

func _ready() -> void:
	BeatCountdown = BeatsPerMove
	Global.beat.connect(countdown)

func countdown(position):

	BeatCountdown -= 1
	if BeatCountdown == 0:
		BeatCountdown = BeatsPerMove

func set_pos():
	position = position.snapped((Vector2.ONE * TILE_SIZE/2))

func _process(_delta: float) -> void:
	TargetSprite.global_position = target_pos
	if BeatCountdown == 1:
		TargetSprite.visible = true
		match TargetingDirection:
			0:
				if global_position.y > Global.PlayerPos.y:
					target_pos = Vector2(position.x, position.y - (TILE_SIZE * MovementRange))
				elif global_position.y < Global.PlayerPos.y:
					target_pos = Vector2(position.x, position.y + (TILE_SIZE * MovementRange))
				else:
					if global_position.x > Global.PlayerPos.x:
						target_pos = Vector2(position.x - (TILE_SIZE * MovementRange), position.y)
					elif global_position.x < Global.PlayerPos.x:
						target_pos = Vector2(position.x + (TILE_SIZE * MovementRange), position.y)

			1:
				if global_position.x > Global.PlayerPos.x:
					target_pos = Vector2(position.x - (TILE_SIZE * MovementRange), position.y)
				elif global_position.x < Global.PlayerPos.x:
					target_pos = Vector2(position.x + (TILE_SIZE * MovementRange), position.y)
				else:
					if global_position.y > Global.PlayerPos.y:
						target_pos = Vector2(position.x, position.y - (TILE_SIZE * MovementRange))
					elif global_position.y < Global.PlayerPos.y:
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
