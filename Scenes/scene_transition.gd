extends CanvasLayer

func _ready() -> void:
	$Door.play("default")


func LoadnewScene(scene: String):
	$Door.play_backwards("default")
	await $Door.animation_finished
	get_tree().change_scene_to_file(scene)
	$Door.play("default")
