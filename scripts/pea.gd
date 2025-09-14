extends Area3D

func _on_area_entered(area: Area3D) -> void:
	if !area.is_in_group("is_Zombie"):
		return
	
	queue_free()

func _process(delta: float) -> void:
	position.z -= delta*3
