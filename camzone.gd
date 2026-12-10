extends Area2D

@export var Target: Marker2D

@export var Wall: StaticBody2D

@export var SpawnEnemies: bool = false

@export var enemies: Array[PackedScene]
@export var enemyPos: Array[Vector2]

@export var Camera: Camera2D

var LivingEnemies: Array


func _on_body_entered(_body: Node2D) -> void:
	Global.Cameovveridepos = Target.global_position
	Global.CameraOverriden = true
	
	if SpawnEnemies:
		Wall.visible = true
		for i in len(enemies):
			var Enemy = enemies[i].instantiate()
			Enemy.global_position = enemyPos[i]
			Enemy.Camera = Camera
			add_child(Enemy)
			LivingEnemies.append(Enemy)
			Enemy.global_position = enemyPos[i].snapped(Vector2(32, 32))
			SpawnEnemies = false


func _on_body_exited(_body: Node2D) -> void:
	Global.CameraOverriden = false

func _process(delta: float) -> void:
	pass
