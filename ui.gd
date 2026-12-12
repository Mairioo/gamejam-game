extends CanvasLayer
@onready var sprite = $Sprite

@onready var HitMissSprite = $Hit_Miss

@onready var Meter: TextureProgressBar = $Meter/meterofsomething

@onready var HPMeter = $HPbar/HpBar

@onready var Casette1: Texture2D
@onready var Casette2: Texture2D

@onready var dialogue = $Dialogue

var EquippedSpell: bool = false

var tween:Tween


func _process(_delta: float) -> void:
	
	$Dollah/Money.text = str("[shake]", str(Global.Money))
	$Spell1.texture = Casette1
	$Spell2.texture = Casette2
	
	HPMeter.value = Global.HP
	sprite.frame = int(Global.LoopProgress)
	if Meter.value == Meter.max_value:
		sprite.animation = "charged"
	else:
		sprite.animation = "default"
		
	if Input.is_action_just_pressed("Swap"):
		if EquippedSpell:
			Global.EquippedSpell = 1
			$CasetteSwap.play("SpellSwap")
		else:
			Global.EquippedSpell = 2
			$CasetteSwap.play_backwards("SpellSwap")
		EquippedSpell = !EquippedSpell



func _on_hit_miss_frame_changed() -> void:
	pass

func Update_meter_value(vaule: int):
	Global.MeterValue += vaule
	if Global.MeterValue <= 0: Global.MeterValue = 0
	if Global.MeterValue >= 100: Global.MeterValue = 100
	if tween: tween.kill()
	tween = create_tween()
	tween.set_ease(Tween.EASE_OUT)
	tween.set_trans(Tween.TRANS_BOUNCE)
	tween.tween_property(Meter, "value", Meter.value + vaule, 0.5)

func add_to_meterValue(number):
	var _rounded = int(round(number))
	
