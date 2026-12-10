extends TextureButton

@export var Price: float

@export_multiline() var Description: String


@onready var CostLabel = $Cost
@onready var DescLabel = $Desc

func _process(_delta: float) -> void:
	CostLabel.text = str("[wave]$", str(Price))
	DescLabel.text = Description
