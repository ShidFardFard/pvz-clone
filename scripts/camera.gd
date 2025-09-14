extends Node3D

var velocity := Vector3.ZERO
var wantVel := Vector3.ZERO

func _physics_process(delta: float) -> void:
	
	wantVel.z = (float(Input.is_action_pressed("cam_moveLeft") and position.z <= 4.0)-float(Input.is_action_pressed("cam_moveRight") and position.z >= -8.0))*10.0*delta
	
	velocity = lerp(velocity, wantVel, delta*5)
	
	position += velocity
