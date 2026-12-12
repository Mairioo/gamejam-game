extends Node
@onready var root = $".."
@onready var spawn_area = $"../Camarea/CollisionShape2D"
@onready var spawn_shape = spawn_area.get_shape().get_rect()
@onready var origin = spawn_area.global_position
const TILE_SIZE = 64
var amount_of_enemies = randi_range(5,10)# chooses a random amount between 5 and 10
var basic_joe = preload("res://Scenes/Characters/basic_joe.tscn")
var speedy_joe = preload("res://scenes/Characters/speedy_joe.tscn")
var did_spawn: bool = false


func random_enemy_pos(enemy_offset):
	print(spawn_shape.position)
	print("origin: ", origin)
	var rectangle := spawn_area.shape as RectangleShape2D
	var half_size := rectangle.size * 0.5
	var x = origin.x + randi_range(spawn_shape.position.x, spawn_shape.end.x)
	var y = origin.y + randi_range(spawn_shape.position.y, spawn_shape.end.y)

	return Vector2(x,y)
	
	
	
func spawn_enemies(enemy_offset):
	for i in range(amount_of_enemies):
		var enemy_pos = random_enemy_pos(enemy_offset)
		print("enemy pos: ",enemy_pos)
		var enemy_type_spawn = randi_range(0,1)
		if enemy_type_spawn == 0:
			print("basic")
			var enemy_instance = basic_joe.instantiate()
			enemy_instance.global_position = enemy_pos
			add_child.call_deferred(enemy_instance)
			print(enemy_instance.position)
		else:
			print("speedy")
			var enemy_instance = speedy_joe.instantiate()
			enemy_instance.global_position = enemy_pos
			add_child.call_deferred(enemy_instance)
			print(enemy_instance.position)
func _ready() -> void:
	pass
func _on_camarea_spawn_enemies(enemy_offset) -> void:
	#spawn_enemies(enemy_offset)
	pass
