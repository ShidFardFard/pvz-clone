extends Node

signal plantJustPlaced(type : int)

signal plantCarrySignal(plantType : int)

enum P_TYPES {
	Sunflower,
	Peashooter
}
const P_SceneLink : Dictionary[int, String] = {
	P_TYPES.Sunflower : "res://scenes/plants/sunflower.tscn",
	P_TYPES.Peashooter : "res://scenes/plants/peashooter.tscn",
}

const P_DataLink : Dictionary[int, String] = {
	P_TYPES.Sunflower : "res://scripts/plant_data/pData_Sunflower.gd",
	P_TYPES.Peashooter : "res://scripts/plant_data/pData_Peashooter.gd",
}
const Name_To_P : Dictionary[String, int] = {
	"Sunflower": P_TYPES.Sunflower,
	"Peashooter": P_TYPES.Peashooter,
}
const P_glbLink : Dictionary[int, String] = {
	P_TYPES.Sunflower : "res://objects/sunflower.glb",
	P_TYPES.Peashooter : "res://objects/peashooter.glb",
}

var tilePos := Vector3(-1,-1,-1)

var plantManager : PlantManager
var collisionNodeManager : CollisionNodes
var sunManager : SunManager

var roundData := RoundData.new()
var pickedPlant := -1 :
	set(new):
		pickedPlant = new
		plantCarrySignal.emit(new)

func _ready() -> void:
	roundData.sunAmmount_Changed.connect(func(): print(roundData.sunAmmount))

func startRound():
	roundData = RoundData.new()
