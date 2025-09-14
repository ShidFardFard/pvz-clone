extends Area3D
class_name FloorTile

func _ready() -> void:
	var tile = abs(position/2.0)
	
	mouse_entered.connect(func():
		Global.collisionNodeManager.setCurrentFloorTile(Vector2(tile.x, tile.z))
		Global.tilePos = tile
		)
	mouse_exited.connect(func():
		Global.collisionNodeManager.setCurrentFloorTile(Vector2(-1,-1))
		Global.tilePos = Vector3(-1, -1, -1)
		)
