extends Addition
class_name Addition_Health

signal has_zeroHealth

@export var baseHealth = 10
var health : int:
	set(new):
		health = clamp(new, 0, baseHealth)
		
		if health <= 0:
			has_zeroHealth.emit()

func _ready() -> void:
	health = baseHealth
