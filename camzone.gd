extends Area2D

@export var Target: Marker2D



func _on_body_entered(_body: Node2D) -> void:
	Global.Cameovveridepos = Target.global_position
	Global.CameraOverriden = true


func _on_body_exited(_body: Node2D) -> void:
	Global.CameraOverriden = false
