extends Area2D

var max_speed := 700
var min_speed := 700
var velocity := Vector2(0, 0)
var steering_factor := 3.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var direction := Vector2(0, 0)
	direction.x = Input.get_axis("Move_Left", "Move_Right")
	direction.y = Input.get_axis("Move_Front", "Move_Back")
	if Input.action_press("Jump_Left(Glass Bridge)"):
		position=Vector2(,)
	elif Input.action_press("Jump_Right"):
		position=Vector2(,)
	if direction.length() > 1.0:
		direction = direction.normalized()
		
	var desired_velocity := max_speed * direction
	var steering := desired_velocity - velocity
	velocity += steering * steering_factor * delta
	position += velocity * delta
