extends Node


const SAVE_PATH = "res://savegame.bin"

func save_game():
	var file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	var data = {
		"PlayerHP": Game.PlayerHP,
		"Gold": Game.Gold,
		"XP": Game.XP,
	}
	var jstr = JSON.stringify(data)
	file.store_line(jstr)

func load_game():
	var file = FileAccess.open(SAVE_PATH, FileAccess.READ)
	if FileAccess.file_exists(SAVE_PATH):
		if not file.eof_reached():
			var cur_line = JSON.parse_string(file.get_line())
			if cur_line:
				Game.PlayerHP = cur_line["PlayerHP"]
				Game.Gold = cur_line["Gold"]
				Game.XP = cur_line["XP"]
				
				
