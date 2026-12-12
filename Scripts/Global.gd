extends Node

var Money: float = 0.0

var BPM: float = 130
var SecondsPerBeat: float = 60/BPM
# hit windows are counted in seconds.
var hit_windows = {
	"Perfect": SecondsPerBeat + 0.05,
	"Good": SecondsPerBeat + 0.025,
	"Okay": SecondsPerBeat/ + 0.030
}
var time_off_beat = 0.0
var LoopProgress: float
var FullLoopProgress: float

var MeterValue = 0

var CurrentLevel: int = 1

var PlayerPos: Vector2
#- Camera Jam -----------------------------
var CameraOverriden: bool = false
var Cameovveridepos: Vector2

#- player stuff --------------------------- 
var HP: int = 100
var MAX_HP: int = 100
#signal Beats
signal beat(position)
signal measures(position)

var EquippedSpell: int = 1
#- CASETTES -------------------------------
var OwnedCassettes = [
	
]

var EquipedSpells = [
	
]


const Cassettes = {
	"fire": preload("res://assets/Spirtes/Casettes/green_Casette8.png"),
	"slash": preload("res://assets/Spirtes/Casettes/green_Casette1.png"),
	"null": preload("res://assets/Spirtes/Casettes/green_Casette5.png"),
	"rage": preload("res://assets/Spirtes/Casettes/green_Casette3.png"),
	"wave": preload("res://assets/Spirtes/Casettes/green_Casette2.png"),
	"tornado": preload("res://assets/Spirtes/Casettes/green_Casette6.png")
}

const Spells = {
	"Fire": preload("res://Scenes/Projectiles/fire.tscn"),
	"Slash": preload("res://Scenes/Projectiles/Longslash.tscn"),
	"Null": preload("res://Scenes/Projectiles/null.tscn"),
	"Rage": preload("res://Scenes/Projectiles/Rage.tscn"),
	"Wave": preload("res://Scenes/Projectiles/Wave.tscn"),
	"Tornado": preload("res://Scenes/Projectiles/Tornado.tscn")
}




func update_global_values(SecperBeat: float):
	SecondsPerBeat = SecperBeat
