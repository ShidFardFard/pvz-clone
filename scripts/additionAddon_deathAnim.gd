extends AdditionAddon
class_name AdditionAddon_DeathAnim

@export var animationPlayer : AnimationPlayer
@export var animationName : String

func _ready() -> void:
	if additionParent is not Addition_Health:
		return
	
	if !(animationPlayer and animationName):
		return
	
	var parent : Addition_Health = additionParent
	
	parent.has_zeroHealth.connect(func():
		animationPlayer.play(animationName)
		)
