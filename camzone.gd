extends Area2D

var Spawned: bool = false

@export var Target: Marker2D

@export var Wall: StaticBody2D

@export var SpawnEnemies: bool = false

@onready var EnemySpawner = $EnemySpawner

@export var enemies: Array[PackedScene]
@export var enemyPos: Array[Vector2]

@export var Camera: Camera2D
var LivingEnemies: Array
signal spawn_enemies
@onready var enemy_area = $CollisionShape2D

func _on_body_entered(_body: Node2D) -> void:
	Wall.set_collision_layer_value(1, true)
	Global.Cameovveridepos = Target.global_position
	Global.CameraOverriden = true
	spawn_enemies.emit(enemy_area.global_position)
	if SpawnEnemies:
		Wall.visible = true
		for i in len(enemies):
			print(i)
			var Enemy = enemies[i].instantiate()
			Enemy.global_position = enemyPos[i]
			Enemy.Camera = Camera
			EnemySpawner.add_child(Enemy)
			Enemy.global_position = enemyPos[i].snapped(Vector2(32, 32))
			LivingEnemies.append(Enemy)
			SpawnEnemies = false
			Spawned = true


func _on_body_exited(_body: Node2D) -> void:
	Global.CameraOverriden = false

func _process(_delta: float) -> void:
	if Spawned and len(EnemySpawner.get_children()) == 0:
		queue_free()
