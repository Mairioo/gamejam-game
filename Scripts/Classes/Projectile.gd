class_name Projectile extends AnimatedSprite2D

const TILE_SIZE:int = 64

@export var SpawnDelayInBeats: int = 0



@export var KillOnFinish: bool = false
@export var KillBeat: int = 1


func _ready() -> void:
	# wait in beats somehow i forgor
	global_position = global_position.snapped((Vector2.ONE * TILE_SIZE)) + Vector2(TILE_SIZE/2, TILE_SIZE/2)

func _process(_delta: float) -> void:
	pass



func _on_animation_finished() -> void:
	if KillOnFinish:
		queue_free()
