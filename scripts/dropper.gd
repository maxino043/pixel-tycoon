extends StaticBody2D

var drop_scene = preload("res://scenes/drop.tscn")
var value = self.get_meta("value", 20)
var time_for_drop = self.get_meta("time_for_drop", 3.0)

func _ready():
	while true:
		await get_tree().create_timer(time_for_drop).timeout
		spawn_drop()

func spawn_drop():
	var drop = drop_scene.instantiate()

	get_parent().add_child(drop)

	drop.global_position = $SpawnMark.global_position
	drop.set_meta("value", value)
