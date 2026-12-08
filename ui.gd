extends CanvasLayer
@onready var sprite = $Sprite

@onready var HitMissSprite = $Hit_Miss

@onready var Meter: TextureProgressBar = $Meter/meterofsomething

@onready var HPMeter = $HPbar/HpBar


var tween:Tween


func _process(_delta: float) -> void:
	HPMeter.value = Global.HP
	sprite.frame = int(Global.LoopProgress)
	if Meter.value == Meter.max_value:
		sprite.animation = "charged"
	else:
		sprite.animation = "default"



func _on_hit_miss_frame_changed() -> void:
	if HitMissSprite.frame == 0:
		if HitMissSprite.animation == "Hit":
			if tween: tween.kill()
			tween = create_tween()
			tween.set_ease(Tween.EASE_OUT)
			tween.set_trans(Tween.TRANS_BOUNCE)
			tween.tween_property(Meter, "value", Meter.value + 7, 0.5)
		else:
			if tween: tween.kill()
			tween = create_tween()
			tween.set_ease(Tween.EASE_OUT)
			tween.set_trans(Tween.TRANS_BOUNCE)
			tween.tween_property(Meter, "value", Meter.value - 7, 0.5)


func add_to_meterValue(number):
	var _rounded = int(round(number))
	
