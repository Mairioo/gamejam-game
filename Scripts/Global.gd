extends Node

var BPM: float = 130
var SecondsPerBeat: float = 60/BPM

var LoopProgress: float
var FullLoopProgress: float

var MeterValue

var PlayerPos: Vector2


#- player stuff --------------------------- 
var HP: int = 2
var MAX_HP: int = 4
#signal Beats
signal beat(position)
signal measures(position)
func update_global_values(SecperBeat: float):
	SecondsPerBeat = SecperBeat
