extends Addition
class_name Addition_SunSpawner

const SUN := preload("res://scenes/sun.tscn")

@export var spawnPoint : Node3D
@export var doesSpawn := true

var timer : Timer

func _ready() -> void:
	for child in get_children():
		if child is Timer:
			timer = child
	
	if !timer:
		timer = Timer.new()
		timer.autostart = true
		timer.wait_time = 7.0+randi_range(-2.0, 2.0)
		add_child(timer)
	
	timer.start()
	
	timer.timeout.connect(timerEnded)

func timerEnded():
	timer.wait_time = 24.0+randi_range(-4.0, 4.0)
	mainSignal.emit()
	if doesSpawn:
		print(spawnPoint.position)
		spawnSun()
	
	timer.start()

func spawnSun():
	Global.sunManager.spawnSun(spawnPoint.position)
