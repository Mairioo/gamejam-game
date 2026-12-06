class_name GenericEnemy extends CharacterBody2D

@export_category("Movement thiugndigsughs")
@export var BeatsPerMove: int = 4
@export var MovementRange: int = 1

@export_category("Visualssauhufahsuf")
@export var TargetSprite: Sprite2D

const TILE_SIZE = 64

var Moveable: bool = true

var target_pos: Vector2 = Vector2(0, 0)

func set_pos():
	position = position.snapped((Vector2.ONE * TILE_SIZE/2))

func _process(_delta: float) -> void:
	TargetSprite.global_position = target_pos
	
	
	if Global.FullLoopProgress == BeatsPerMove - 2:
		TargetSprite.visible = true
		target_pos = Vector2(position.x + TILE_SIZE, position.y)
	else:
		TargetSprite.visible = false
		
	if Global.FullLoopProgress + 1 == BeatsPerMove:
		if Moveable:
			position.x += TILE_SIZE
			Moveable = false
	else:
		Moveable = true
	set_pos()
