extends Node

var BPM: float = 120
var SecondsPerBeat: float = 0.5

var LoopProgress: float
var FullLoopProgress: float

var MeterValue

signal Beats

func update_global_values(SecperBeat: float):
	SecondsPerBeat = SecperBeat
