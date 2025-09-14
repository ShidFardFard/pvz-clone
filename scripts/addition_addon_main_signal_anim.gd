extends AdditionAddon
class_name AdditionAddon_MainSignalAnim

@export var animationPlayer : AnimationPlayer
@export var animationName : String
@export var animationIdleName : String

func _ready() -> void:
	get_parent().mainSignal.connect(playAnim)

func playAnim():
	if !(animationPlayer and animationName):
		return
	
	animationPlayer.play(animationName)
	await animationPlayer.animation_finished
	if !animationIdleName:
		return
	animationPlayer.play(animationIdleName)
	
