extends Label

func _process(_delta) -> void:
	self.text = "Money: " + str(Global.money)
