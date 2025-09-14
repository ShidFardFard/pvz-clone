extends Node3D
class_name PlantManager

var plantList : Dictionary[Vector2, int]

func _ready() -> void:
	plantList = {}
	Global.plantManager = self
	
	Global.plantCarrySignal.connect(plantCarryMaybeIdk)

var isCarrying := false
func plantCarryMaybeIdk(plantEnum):
	if plantEnum == -1:
		for child in $grabbedPlant.get_children():
			child.queue_free()
		isCarrying = false
		return
	
	isCarrying = true
	var plantGlb = load(Global.P_glbLink[plantEnum]).instantiate()
	$grabbedPlant.add_child(plantGlb)

var mouseMotion : Vector2
func grabbedPlantMotion(event: InputEvent) -> void:
	if event is not InputEventMouseMotion:
		return
	mouseMotion = event.relative

func _input(event: InputEvent) -> void:
	grabbedPlantMotion(event)
	
	if event is not InputEventMouseButton:
		return
	
	if event.button_index != 1:
		return
	
	if event.pressed:
		return
	
	if Global.pickedPlant == -1:
		return
	
	if Global.tilePos == Vector3(-1,-1,-1):
		plantCarryMaybeIdk(-1)
		return
	
	Global.plantManager.addPlant(Global.pickedPlant, Vector2(Global.tilePos.x, Global.tilePos.z))
	Global.pickedPlant = -1

func addPlant(plantType : int, tilePos : Vector2):
	if plantList.get(tilePos) != null:
		return
	
	var plantData : PlantData = load(Global.P_DataLink[plantType]).new()
	
	if plantData.sunAmmount > Global.roundData.sunAmmount:
		return
	
	var newPlantScene = load(Global.P_SceneLink[plantType])
	var newPlant : Area3D = newPlantScene.instantiate()
	newPlant.position = -Vector3(tilePos.x, 0, tilePos.y)*2.0
	newPlant.rotation.z = deg_to_rad(10/(tilePos.x+1)+7)
	
	Global.roundData.sunAmmount -= plantData.sunAmmount
	
	add_child(newPlant)
	Global.plantJustPlaced.emit(plantType)
	
	plantList[tilePos] = plantType
	
func _process(delta: float) -> void:
	if isCarrying:
		$grabbedPlant.global_position = getMousePos3d()+Vector3(0,0.5,0)
		$grabbedPlant.rotation = lerp($grabbedPlant.rotation, Vector3(deg_to_rad(mouseMotion.x), 0, deg_to_rad(mouseMotion.y+15)), delta*5)

func getMousePos3d() -> Vector3:
	var mousePos = get_viewport().get_mouse_position()
	var rayLength = 1000
	var from = $"../camera/Camera3D".project_ray_origin(mousePos)
	var to = from + $"../camera/Camera3D".project_ray_normal(mousePos) * rayLength
	var space = get_world_3d().direct_space_state
	
	var rayQuery = PhysicsRayQueryParameters3D.new()
	rayQuery.from = from
	rayQuery.to = to
	var result = space.intersect_ray(rayQuery)
	return(result["position"])
