extends Area2D

@export var left_panels : Array[Node]
@export var right_panels : Array[Node]
var next_tile:=0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("Move_Left"):
		if randi_range(0,1)==1:
			queue_free()
			left_panels[next_tile].queue_free()
		else:
			var next_panels=left_panels[next_tile]
			position=next_panels.position
			next_tile+=1
			if next_tile==7:
				get_tree().change_scene_to_file("tug_of_war.tscn")
	elif Input.is_action_just_pressed("Move_Right"):
		if randi_range(0,1)==1:
			queue_free()
			right_panels[next_tile].queue_free()
		else:
			var next_panels=right_panels[next_tile]
			position=next_panels.position
			next_tile+=1
			if next_tile==7:
				get_tree().change_scene_to_file("tug_of_war.tscn")
		
		#position=Vector2(,)
	
