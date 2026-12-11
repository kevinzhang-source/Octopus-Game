extends Area2D

@export var left_panels : Array[Node]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("Jump_Left(Glass Bridge)"):
		if randi_range(0,1)==1:
			queue_free()
		#position=Vector2(,)
	elif Input.is_action_just_pressed("Jump_Right"):
		pass
		#position=Vector2(,)
	
