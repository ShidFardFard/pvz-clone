extends Node
class_name AdditionAddon

signal parentAdded

var additionParent : Addition

func _ready() -> void:
	additionParent = get_parent()
	parentAdded.emit()
