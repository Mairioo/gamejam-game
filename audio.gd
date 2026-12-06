extends AudioStreamPlayer
@export var bpm: int
@export var total_measures = 4
#@export var song: AudioStreamMP3
@onready var beats_before_song = $Timer
var song_position = 0.0
var song_position_in_beats = 1

var sixteeth_note_beats: int

var seconds_per_beat = 60.0 / bpm
var beats_before_start = 0
var last_reported_beat = 1
var measure = 1
var closest = 0.0
var time_off_beat = 0.0
signal beat(position)
signal measures(position)

func _ready() -> void:
	play()
	seconds_per_beat = 60.0 / bpm
	Global.BPM = self.bpm
	Global.update_global_values(seconds_per_beat)

func _process(_delta: float) -> void:
	if playing:
		
		print(Global.FullLoopProgress)
		Global.LoopProgress = fposmod(sixteeth_note_beats, 4)
		Global.FullLoopProgress = fposmod(song_position_in_beats, 4)
		
		song_position = get_playback_position() + AudioServer.get_time_since_last_mix()
		song_position -= AudioServer.get_output_latency()
		song_position_in_beats = int(floor(song_position / seconds_per_beat)) + beats_before_start
		sixteeth_note_beats = int(floor(song_position / seconds_per_beat*4)) + beats_before_start
		_report_beat()

func _report_beat():
	if last_reported_beat < song_position_in_beats:
		if measure > total_measures:
			measure = 1
		emit_signal("beat",song_position_in_beats)
		emit_signal("measures", measure)
		last_reported_beat = song_position_in_beats
		measure += 1

func play_beat_offset(num):
	beats_before_start = num
	beats_before_song.wait_time = seconds_per_beat
	beats_before_song.start()
func play_from_beat(beat,offset):
	play()
	seek(beat * seconds_per_beat)
	beats_before_start = offset
	measure = beat % measures
	
func _on_timer_timeout() -> void:
	song_position_in_beats += 1
	if song_position_in_beats < beats_before_start:
		beats_before_song.start()
	elif song_position_in_beats == beats_before_start - 1:
		beats_before_song.wait_time = beats_before_song - (AudioServer.get_time_to_next_mix() + AudioServer.get_output_latency())
		beats_before_song.start()
	else:
		play()
		beats_before_start.start()
		
	_report_beat()
