extends AudioStreamPlayer

@export var soundChoices : Array[AudioStream]
@export var waitTime := 5.0

var timer : Timer
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	for child in get_children():
		if child is Timer:
			timer = child
	
	if timer == null:
		timer = Timer.new()
		add_child(timer)
	
	timer.wait_time = waitTime
	timer.start()
	
	timer.timeout.connect(onTimeout)

func onTimeout():
	if !soundChoices:
		return
	
	stream = soundChoices.pick_random()
	
	play()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
