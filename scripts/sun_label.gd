extends Label
var lerpSun : float
func _process(delta: float) -> void:
	lerpSun = lerp(lerpSun, float(Global.roundData.sunAmmount), delta*6.0)
	text = str(int(lerpSun+0.4))
