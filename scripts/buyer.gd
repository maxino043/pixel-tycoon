extends Area2D

var dropper_scene = preload("res://scenes/dropper.tscn")

var dropper_index: int = -1
var dropper_value: int = 10
var time_for_drop: float = 2.0
var price: int = 100

var purchased: bool = false
var animating: bool = false

func _ready() -> void:
	dropper_index = int(get_meta("dropper_index", -1))
	dropper_value = int(get_meta("dropper_value", 10))
	time_for_drop = float(get_meta("time_for_drop", 2.0))
	price = int(get_meta("price", 100))

	body_entered.connect(on_body_entered)

	if dropper_index < 0 or dropper_index >= Global.bought_dropper.size():
		push_error("Invalid dropper_index: " + str(dropper_index))
		set_deferred("monitoring", false)
		return

	if Global.bought_dropper[dropper_index]:
		call_deferred("spawn_dropper")
	
	$Control/Label.text = "Price: " + str(price)

func spawn_dropper() -> void:
	purchased = true

	var dropper = dropper_scene.instantiate()
	dropper.set_meta("value", dropper_value)
	dropper.set_meta("time_for_drop", time_for_drop)

	var parent = get_parent()
	parent.add_child.call_deferred(dropper)
	dropper.global_position = $SpawnMark.global_position

	queue_free()

func on_body_entered(body: Node2D) -> void:
	if not body is CharacterBody2D:
		return
	if purchased or animating:
		return
	if dropper_index < 0 or dropper_index >= Global.bought_dropper.size():
		return
	if Global.money < price:
		return

	animating = true
	$AnimatedSprite2D.play("touch")
	await $AnimatedSprite2D.animation_finished

	Global.bought_dropper[dropper_index] = true
	Global.money -= price
	Global.save_game()

	spawn_dropper()
