extends Node

var money: int = 100
const SAVE_PATH = "user://savegame.json"

var bought_dropper: Array[bool] = [false, false, false]


func _ready() -> void:
	load_game()


func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_CLOSE_REQUEST:
		save_game()


func reset_game() -> void:
	money = 100
	bought_dropper = [false, false, false]

	if FileAccess.file_exists(SAVE_PATH):
		var error = DirAccess.remove_absolute(
			ProjectSettings.globalize_path(SAVE_PATH)
		)

		if error != OK:
			push_error("Failed to delete save file: " + str(error))

	save_game()

	print("Game data reset!")

	get_tree().call_deferred("reload_current_scene")


func save_game() -> void:
	var save_data = {
		"money": money,
		"bought_dropper": bought_dropper
	}

	var file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)

	if file:
		file.store_string(JSON.stringify(save_data))
		file.close()
		print("Game saved!")
	else:
		push_error("Save failed: " + str(FileAccess.get_open_error()))


func load_game() -> void:
	if not FileAccess.file_exists(SAVE_PATH):
		print("No save found!")
		return

	var file = FileAccess.open(SAVE_PATH, FileAccess.READ)

	if file == null:
		push_error("Cannot open save: " + str(FileAccess.get_open_error()))
		return

	var json = JSON.new()
	var result = json.parse(file.get_as_text())
	file.close()

	if result != OK:
		push_error("Save corrupted: " + json.get_error_message())
		return

	var data = json.data

	if typeof(data) != TYPE_DICTIONARY:
		push_error("Invalid save format!")
		return

	money = int(data.get("money", 100))

	var saved_droppers = data.get("bought_dropper", [])

	if typeof(saved_droppers) != TYPE_ARRAY:
		push_error("Invalid bought_dropper data!")
		return

	for i in range(min(saved_droppers.size(), bought_dropper.size())):
		bought_dropper[i] = bool(saved_droppers[i])

	print("Loaded money: ", money)
	print("Loaded droppers: ", bought_dropper)
