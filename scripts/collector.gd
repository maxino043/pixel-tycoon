extends Area2D

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if body is RigidBody2D:
		var value = body.get_meta("value", 10)
		Global.money += value
		body.queue_free()
		Global.save_game()
