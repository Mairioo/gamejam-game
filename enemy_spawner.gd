extends Node
@onready var root = $".."
@onready var spawn_area = $"../Camarea/CollisionShape2D"
const TILE_SIZE = 64
var amount_of_enemies = randi_range(5,10)# chooses a random amount between 5 and 10
var basic_joe = preload("res://Scenes/Characters/basic_joe.tscn")
var speedy_joe = preload("res://scenes/Characters/speedy_joe.tscn")
var did_spawn: bool = false
func random_enemy_pos():
	var shape = spawn_area.shape
	var half_size = shape.size * 0.5
	var random_point = Vector2(randf_range(-half_size.x,half_size.x),
	randf_range(-half_size.y,half_size.y)
	)
	return random_point
func spawn_enemies():
	for i in range(amount_of_enemies):
		var enemy_pos = random_enemy_pos()
		var enemy_type_spawn = randi_range(0,1)
		if enemy_type_spawn == 0:
			print("basic")
			var enemy_instance = basic_joe.instantiate()
			enemy_instance.global_position = enemy_pos
			add_child.call_deferred(enemy_instance)
			print(enemy_instance.global_position)
		else:
			print("speedy")
			var enemy_instance = speedy_joe.instantiate()
			enemy_instance.global_position = enemy_pos
			add_child.call_deferred(enemy_instance)
			print(enemy_instance.global_position)
func _ready() -> void:
	pass
func test():
	print("Hiiii")
func _on_camarea_spawn_enemies() -> void:
	spawn_enemies()
