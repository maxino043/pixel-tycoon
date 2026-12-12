extends Area2D

@export var belt_speed: float = 150.0
var items: Array[RigidBody2D] = []

func _ready():
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _physics_process(_delta: float) -> void:
	for item in items:
		if is_instance_valid(item):
			item.linear_velocity.x = belt_speed
			
func _on_body_entered(body):
	if body is RigidBody2D:
		if not items.has(body):
			items.append(body)
			
func _on_body_exited(body):
	items.erase(body)
