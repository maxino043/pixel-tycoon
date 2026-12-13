extends Button

func _pressed() -> void:
	print("button pressed")
	Global.reset_game()
	print("saved data reseted!")
