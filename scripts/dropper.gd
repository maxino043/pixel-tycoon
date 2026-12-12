extends StaticBody2D

var drop_scene = preload("res://scenes/drop.tscn")

func _ready():
	while true:
		await get_tree().create_timer(3.0).timeout
		spawn_drop()

func spawn_drop():
	var drop = drop_scene.instantiate()

	get_parent().add_child(drop)
	drop.global_position = $SpawnMark.global_position
