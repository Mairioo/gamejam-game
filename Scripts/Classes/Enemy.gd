class_name GenericEnemy extends CharacterBody2D

@export_category("Movement thiugndigsughs")
@export var BeatsPerMove: int = 4
@export var MovementRange: int = 1

@export_category("Visualssauhufahsuf")
@export var TargetSprite: Sprite2D

const TILE_SIZE = 64

var Moveable: bool = true

var target_pos: Vector2 = Vector2(0, 0)

var BeatCountdown = BeatsPerMove

func _ready() -> void:
	BeatCountdown = BeatsPerMove
	Conductor.beat.connect(countdown)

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
		target_pos = Vector2(position.x + (TILE_SIZE * MovementRange), position.y)
	else:
		TargetSprite.visible = false
		
	if BeatCountdown == BeatsPerMove:
		if Moveable:
			position.x += TILE_SIZE
			Moveable = false
	else:
		Moveable = true
	set_pos()
