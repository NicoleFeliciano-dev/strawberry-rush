extends GPUParticles2D


func _physics_process(_delta: float) -> void:
	if get_global_mouse_position():
		global_position = get_global_mouse_position()
