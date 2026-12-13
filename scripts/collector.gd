extends Area2D

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if body is RigidBody2D:
		Global.money += 10
		body.queue_free()
		Global.save_game()
