extends Area2D

@export var belt_speed: float = 150.0

var items: Array[RigidBody2D] = []

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _physics_process(_delta: float) -> void:
	for item in items:
		if not is_instance_valid(item):
			items.erase(item)
			continue

		var velocity := item.linear_velocity
		velocity.x = belt_speed
		item.linear_velocity = velocity

func _on_body_entered(body: Node2D) -> void:
	if body is RigidBody2D and not items.has(body):
		items.append(body)

func _on_body_exited(body: Node2D) -> void:
	if body is RigidBody2D:
		items.erase(body)
