extends Node

var money: int = 100

const SAVE_PATH = "user://savegame.json"

func _ready():
	load_game()
	
#func autosave():
#	while true:
#		await get_tree().create_timer(10.0).timeout
#		save_game()
		
func _notification(what):
	if what == NOTIFICATION_WM_CLOSE_REQUEST:
		save_game()

func save_game():
	var save_data = {
		"money": money
	}
	
	var file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	
	if file:
		file.store_string(JSON.stringify(save_data))
		file.close()
		print("Game saved!")
	else:
		print("Save failed!")
		
func load_game():
	if not FileAccess.file_exists(SAVE_PATH):
		print("No save found!")
		return
	
	var file = FileAccess.open(SAVE_PATH, FileAccess.READ)
	
	if file == null:
		return
		
	var json = JSON.new()
	var result = json.parse(file.get_as_text())
	file.close()
	
	if result != OK:
		print("Save file is corrupted!")
		return
		
	var data = json.data
	
	if typeof(data) != TYPE_DICTIONARY:
		return
		
	money = data.get("money", 0)
