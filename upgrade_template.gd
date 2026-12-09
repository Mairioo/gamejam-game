extends ColorRect
class_name Upgrade

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
#its 5:54 so im gonna record voice lines n go to bed, go wild with this in the meantime. - Myra
class Upgrade_template:
	var name: String
	var image: String
	var price: int
	
	func _init(upgrade_name:String, upgrade_image: String, upgrade_price: int) -> void:
		name = upgrade_name
		image = upgrade_image
		price = upgrade_price
		
