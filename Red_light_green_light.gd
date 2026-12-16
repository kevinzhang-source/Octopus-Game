extends Node2D
var red_light := false
@export var forward : Sprite2D
@export var backward : Sprite2D
@export var timer : Timer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer.wait_time = randi_range(2.0, 4.5)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass # Replace with function body.


func _on_timer_timeout() -> void:
	if (red_light == true):
		red_light = false
		backward.show()
		forward.hide()
	else:
		red_light = true
		backward.hide()
		forward.show()
	timer.wait_time = randf_range(2.0, 4.5)
	
