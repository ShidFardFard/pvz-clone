extends Control

@export var selectionMult := Vector2(0, 1)

@export_enum("Sunflower", "Peashooter") var plantType : String
var plantEnum : int

var canSelect := true
var plantData : PlantData

func _ready() -> void:
	plantEnum = Global.Name_To_P[plantType]
	plantData = load(Global.P_DataLink[plantEnum]).new()
	$SubViewportContainer/SubViewport/Label.text = "COST: "+str(plantData.sunAmmount)
	
	$ProgressBar/Timer.wait_time = plantData.placementCooldown
	$SubViewportContainer/SubViewport/Node3D.add_child(load(Global.P_glbLink[plantEnum]).instantiate())
	
	Global.plantJustPlaced.connect(plantPlaced)
	
	$ProgressBar/Timer.start()

func plantPlaced(type):
	if type != plantEnum:
		return
	
	canSelect = false
	$ProgressBar/Timer.start()

func _on_gui_input(event: InputEvent) -> void:
	if !canSelect:
		return
	
	if event is not InputEventMouseButton:
		return
	
	if event.button_index != 1:
		return
	
	if Global.roundData.sunAmmount < plantData.sunAmmount:
		return
	
	if event.pressed:
		Global.pickedPlant = plantEnum

func _process(delta: float) -> void:
	$ProgressBar.visible = !canSelect
	if Global.roundData.sunAmmount < plantData.sunAmmount:
		$ProgressBar.visible = true
	
	$ProgressBar.value = $ProgressBar/Timer.time_left/plantData.placementCooldown

func _on_timer_timeout() -> void:
	canSelect = true

var b4Pos : Vector2
func _on_mouse_entered() -> void:
	print("A")
	b4Pos = position
	position += 10*selectionMult

func _on_mouse_exited() -> void:
	position = b4Pos
