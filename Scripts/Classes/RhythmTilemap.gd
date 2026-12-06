class_name RhythmTilemap extends TileMapLayer

@export var TileSourceID: int = 0
@export var OnBeatFrameID: Vector2
@export var OffBeatFrameID: Vector2


@export_enum("Horizontal Wave", "Vertical Wave", "Every Tile", "Diagonal Wave") var Pattern: int

func _process(_delta: float) -> void:
	if Pattern == 0:
		for coords: Vector2i in get_used_cells():
			if coords.x % 2 == 0:
				if int(Global.FullLoopProgress) % 2 == 0:
					set_cell(coords, TileSourceID, OnBeatFrameID, 0)
				else:
					set_cell(coords, TileSourceID, OffBeatFrameID, 0)
			else:
				if int(Global.FullLoopProgress) % 2 != 0:
					set_cell(coords, TileSourceID, OnBeatFrameID, 0)
				else:
					set_cell(coords, TileSourceID, OffBeatFrameID, 0)

	if Pattern == 1:
		for coords: Vector2i in get_used_cells():
			if coords.y % 2 == 0:
				if int(Global.FullLoopProgress) % 2 == 0:
					set_cell(coords, TileSourceID, OnBeatFrameID, 0)
				else:
					set_cell(coords, TileSourceID, OffBeatFrameID, 0)
			else:
				if int(Global.FullLoopProgress) % 2 != 0:
					set_cell(coords, TileSourceID, OnBeatFrameID, 0)
				else:
					set_cell(coords, TileSourceID, OffBeatFrameID, 0)

	if Pattern == 2:
		for coords: Vector2i in get_used_cells():
			if int(Global.FullLoopProgress) % 2 == 0:
				set_cell(coords, TileSourceID, OnBeatFrameID, 0)
			else:
				set_cell(coords, TileSourceID, OffBeatFrameID, 0)

	if Pattern == 3:
		for coords: Vector2i in get_used_cells():
			if coords.y % 2 == 0:
				if int(Global.FullLoopProgress) % 2 == 0:
					if coords.x % 2 == 0:
						set_cell(coords, TileSourceID, OnBeatFrameID, 0)
					else:
						set_cell(coords, TileSourceID, OffBeatFrameID, 0)
				else:
					if coords.x % 2 == 0:
						set_cell(coords, TileSourceID, OffBeatFrameID, 0)
					else:
						set_cell(coords, TileSourceID, OnBeatFrameID, 0)
			else:
				if int(Global.FullLoopProgress) % 2 == 0:
					if coords.x % 2 == 0:
						set_cell(coords, TileSourceID, OffBeatFrameID, 0)
					else:
						set_cell(coords, TileSourceID, OnBeatFrameID, 0)
				else:
					if coords.x % 2 == 0:
						set_cell(coords, TileSourceID, OnBeatFrameID, 0)
					else:
						set_cell(coords, TileSourceID, OffBeatFrameID, 0)
