extends Area3D
class_name Sun

@export var fallingMode := false

@export var sunAmmount := 25

@export var startingVelXZ := Vector2.ZERO
@export var startingVelY := 5.0
var previousStartingVelY
var rayMesh : QuadMesh
func _ready() -> void:
	rayMesh = QuadMesh.new()
	$MeshInstance3D/MeshInstance3D.mesh = rayMesh
	@warning_ignore("unused_parameter")
	input_event.connect(func(cam, event, eventPos, normal, shapeIDX):
		if event is not InputEventMouseButton:
			return
		
		if event.button_index != 1:
			return
		
		if !event.pressed:
			return
		
		collected()
		)

func _physics_process(delta: float) -> void:
	if position.y >= 0.0:
		startingVelY -= get_gravity() * delta
		
		if fallingMode and startingVelY <= -5.0:
			startingVelY = -5.0
			
	else:
		startingVelY = 0.0
		startingVelXZ = Vector2.ZERO
	
	#print(startingVelY)
	rayMesh.size = Vector2($MeshInstance3D.scale.x*1.5, $MeshInstance3D.scale.x*1.5)
	
	position += Vector3(startingVelXZ.x, startingVelY, startingVelXZ.y)*delta
	
	previousStartingVelY = startingVelY

func anim_queueFree():
	queue_free()

func collected():
	$AnimationPlayer.play("collected")
	$CollisionShape3D.disabled = true
	Global.roundData.sunAmmount += sunAmmount

func _on_timer_timeout() -> void:
	$blinking.start()


var timesBlinked := 0
func _on_blinking_timeout() -> void:
	visible = !visible
	
	if timesBlinked >= 10:
		queue_free()
	
	timesBlinked += 1
