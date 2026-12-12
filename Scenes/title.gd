extends CanvasLayer

var Beat: bool = false

@onready var Title1 = $BOOMBOX
@onready var Title2 = $BREAKER

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Conductor.connect("bop", Bop)
	Conductor.start()
	Conductor.play()
	$VBoxContainer/Start.grab_focus()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	
	Title1.scale = Title1.scale.move_toward(Vector2(2.0, 2.0), 0.01)
	Title2.scale = Title2.scale.move_toward(Vector2(2.0, 2.0), 0.01)
	
	$ColorRect.material.set_shader_parameter("cierre_picos", move_toward($ColorRect.material.get_shader_parameter("cierre_picos"), 0.1, 0.005))
	if Input.is_action_just_pressed("arrow_down"):
		Bop()


func Bop():
	Beat = !Beat
	if Beat: 
		Title1.scale = Vector2(2.1, 2.1)
	else:
		Title2.scale = Vector2(2.1, 2.1)
		
	
	$ColorRect.material.set_shader_parameter("cierre_picos", 0.2)
	#$ColorRect.material.set_shader_parameter("cierre_picos", move_toward()0.1)
	print($ColorRect.material.get_shader_parameter("cierre_picos"))


func _on_quit_pressed() -> void:
	get_tree().quit()


func _on_start_pressed() -> void:
	SceneTransition.LoadnewScene("res://Scenes/levels/level 1.tscn")
