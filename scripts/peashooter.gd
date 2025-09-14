extends Area3D

const PEA = preload("res://scenes/pea.tscn")

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	if $RayCast3D.is_colliding():
		raycastColliding($RayCast3D.get_collider())

func raycastColliding(collider : Node):
	if !collider.is_in_group("is_Zombie"):
		return
	
	if $AnimationPlayer.current_animation == "shoot":
		return
	
	$AnimationPlayer.play("shoot")

func animationSwapToIdle():
	$AnimationPlayer.play("idle")

func spawnPea():
	var newPea = PEA.instantiate()
	newPea.position = $RayCast3D.position
	add_child(newPea)
