extends Area2D

var progress := 0.0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_progress(0)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	set_progress(progress - 10.0 * delta)
	if Input.is_action_just_pressed("Pull"):
		set_progress(progress + 2)

func set_progress(new_progress: float) -> void:
	progress = new_progress
	if progress > 100:
		get_tree().change_scene_to_file("finish_stage_real.tscn")
	if progress < 0:
		progress = 0
	get_node("ProgressBar").value = progress
