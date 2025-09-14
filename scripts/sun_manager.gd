extends Node3D
class_name SunManager

const SUN := preload("res://scenes/sun.tscn")

func _ready() -> void:
	Global.sunManager = self

func _on_sun_spawner_timer_timeout() -> void:
	var sundim : Vector3 = $sunDimentions.shape.size/2.0
	var randDimentions = Vector3(randi_range(-sundim.x, sundim.x), 0, randi_range(-sundim.y, sundim.y))
	
	spawnSun(randDimentions+$sunDimentions.position)
	
func spawnSun(spawnPosition : Vector3):
	var newSun : Sun = SUN.instantiate()
	newSun.fallingMode = true
	newSun.startingVelXZ = Vector2(randf_range(-1.0, 1.0), randf_range(-1.0, 1.0)).normalized()
	newSun.position = spawnPosition+Vector3(0,1,0)
	$suns.add_child(newSun)
