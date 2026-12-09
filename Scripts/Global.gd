extends Node

var BPM: float = 130
var SecondsPerBeat: float = 60/BPM
# hit windows are counted in seconds.
var hit_windows = {
	"Perfect": SecondsPerBeat + 0.25,
	"Good": SecondsPerBeat + 0.025,
	"Okay": SecondsPerBeat/ + 0.030
}
var time_off_beat = 0.0
var LoopProgress: float
var FullLoopProgress: float

var MeterValue = 0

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


const Spells = {
	"Generic": preload("res://Scenes/Projectiles/fire.tscn")
}


func update_global_values(SecperBeat: float):
	SecondsPerBeat = SecperBeat
