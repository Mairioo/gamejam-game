extends ColorRect
@onready var upgrade_name_label = $upgrade_name_label
@onready var upgrade_image = $upgrade_image
@onready var upgrade_price_label = $buy_button/price
var upgrade_data
# Called when the node enters the scene tree for the first time.

func setup_upgrades(data:Upgrade.Upgrade_template):
	upgrade_data = data
	upgrade_name_label.text = upgrade_data.name
	upgrade_price_label.text = upgrade_data.price
