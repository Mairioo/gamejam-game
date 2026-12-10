extends Node

class_name Upgrade
var upgrade_data: Upgrade.Upgrade_template
class Upgrade_template:
	var name: String
	var image: String
	var price: int
	
	func _init(upgrade_name:String, upgrade_image: String, upgrade_price: int) -> void:
		name = upgrade_name
		image = upgrade_image
		price = upgrade_price
