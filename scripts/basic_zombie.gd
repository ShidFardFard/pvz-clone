extends Area3D
class_name BasicZombie

var plant : Area3D

func _process(delta: float) -> void:
	if !plant:
		position.z += delta*0.2

func _on_area_entered(area: Area3D) -> void:
	if !area.is_in_group("is_Plant"):
		return
	print(area.get_groups())
	
	plant = area
