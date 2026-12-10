extends Node
@onready var root = $".."
const TILE_SIZE = 64
var amount_of_enemies = randi_range(5,11)# chooses a random amount between 5 and 10
var enemy_scene = preload("res://basic_joe.tscn")
func spawn_enemies():
	for i in range(amount_of_enemies):
		var enemy_instance = enemy_scene.instantiate()
		add_child.call_deferred(enemy_instance)
		enemy_instance.set_pos()
func _ready() -> void:
	print("Amount: ", amount_of_enemies)
	spawn_enemies()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
