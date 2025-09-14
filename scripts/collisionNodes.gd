extends Node3D
class_name CollisionNodes

@export var background : BackgroundNode

func _ready() -> void:
	Global.collisionNodeManager = self

func setCurrentFloorTile(vec2 : Vector2):
	background.floorMesh.material_override.set("shader_parameter/highlightedSquare", vec2)
