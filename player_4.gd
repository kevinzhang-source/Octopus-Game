extends Node2D

var max_speed := 1200.0
var velocity := Vector2(0, 0)
var steering_factor := 3.0
var health := 50
var gem_count := 0



func _process(delta: float) -> void:
	# 1. Check if health has reached 0 to delete the ship (Bounds / Status Check)
	if health <= 0:
		queue_free()
		return # Exit early so we don't process movement for a dead ship

	var direction := Vector2(0, 0)
	direction.x = Input.get_axis("Move_Left", "Move_Right")
	direction.y = Input.get_axis("Move_Front", "Move_Back")

	if direction.length() > 1.0:
		direction = direction.normalized()

	var desired_velocity := max_speed * direction
	var steering := desired_velocity - velocity
	velocity += steering * steering_factor * delta
	position += velocity * delta
