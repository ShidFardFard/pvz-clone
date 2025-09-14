extends Resource
class_name RoundData

signal sunAmmount_Changed

@export var sunAmmount := 300:
	set(new):
		sunAmmount = new
		sunAmmount_Changed.emit()
