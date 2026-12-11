extends TextureButton

@export var CasetteValue: PackedScene

@export var Price: float

@export_multiline() var Description: String


@onready var CostLabel = $Cost
@onready var DescLabel = $Desc

@onready var Check = $Check
@onready var Equipped = $Equipped

func _process(_delta: float) -> void:
	CostLabel.text = str("[wave]$", str(Price))
	DescLabel.text = Description
	if CasetteValue in Global.OwnedCassettes:
		Check.visible = true
	else:
		Check.visible = false
	if CasetteValue in Global.EquipedSpells:
		Equipped.visible = true
	else:
		Equipped.visible = false


func _on_pressed() -> void:
	if Global.Money >= Price:
		Global.Money -= Price
	if CasetteValue in Global.OwnedCassettes:
		Global.EquipedSpells.insert(0, CasetteValue)
		if len(Global.EquipedSpells) > 2: Global.EquipedSpells.remove_at(-1)
		return
	else:
		Global.OwnedCassettes.append(CasetteValue)
	
