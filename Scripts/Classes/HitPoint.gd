class_name HitPoint extends AnimatedSprite2D

@export var Default_Value: int

@export var LoopAnimation: String
@export var BreakAnimation: String

const OffsetY = 75


func _process(_delta: float) -> void:
	
	global_position = Vector2(get_parent().global_position.x, get_parent().global_position.y + (OffsetY * Default_Value))
	
	if Global.HP < Default_Value:
		modulate = "ffffff66"
		play(BreakAnimation)
	else:
		animation = LoopAnimation
		frame = int(Global.LoopProgress)
