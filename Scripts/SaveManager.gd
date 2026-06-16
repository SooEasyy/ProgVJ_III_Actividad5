extends Node

const SAVE_PATH = "user://savegame.json"

func save_v01(score, bgm_enabled):

	var data = {
		"version": "0.1",
		"score": score,
		"bgm_enabled": bgm_enabled
	}

	var file = FileAccess.open(
		SAVE_PATH,
		FileAccess.WRITE
	)

	file.store_string(
		JSON.stringify(data, "\t")
	)

	file.close()
	
func load_v01():

	if !FileAccess.file_exists(SAVE_PATH):
		return null

	var file = FileAccess.open(
		SAVE_PATH,
		FileAccess.READ
	)

	var text = file.get_as_text()

	file.close()

	var data = JSON.parse_string(text)

	if data == null:
		return null

	if data["version"] > "0.1":

		return {
			
		"error": "No se puede cargar una version superior"
	}

	return data

func save_v03(score, frog_position, bgm_enabled, sfx_enabled):

	var data = {
		"version": "0.3",
		"score": score,
		"frog_position": {
			"x": frog_position.x,
			"y": frog_position.y
		},
		"bgm_enabled": bgm_enabled,
		"sfx_enabled": sfx_enabled
	}

	var file = FileAccess.open(
		SAVE_PATH,
		FileAccess.WRITE
	)

	file.store_string(
		JSON.stringify(data, "\t")
	)

	file.close()
	
	
func load_v03():

	if !FileAccess.file_exists(SAVE_PATH):
		return null

	var file = FileAccess.open(
		SAVE_PATH,
		FileAccess.READ
	)

	var text = file.get_as_text()

	file.close()

	var data = JSON.parse_string(text)

	if data == null:
		return null

	if data["version"] == "0.1":

		if !data.has("frog_position"):
			data["frog_position"] = {
				"x": 0,
				"y": 0
			}

		if !data.has("sfx_enabled"):
			data["sfx_enabled"] = true

	return data
	
func clear_save():

	if FileAccess.file_exists(SAVE_PATH):
		DirAccess.remove_absolute(SAVE_PATH)
