extends CharacterBody3D

const SPEED: float = 4.0
const TURN_SPEED: float = 15.0

@onready var model: Node3D = $Model

var input_dir: Vector2 = Vector2.ZERO

func _process(_delta: float) -> void:
	input_dir = Input.get_vector("right", "left", "down", "up")

func _physics_process(delta: float) -> void:
	var direction := transform.basis * Vector3(input_dir.x, 0.0, input_dir.y)
	velocity = direction * SPEED
	move_and_slide()
	
	if input_dir:
		var target_angle := atan2(-input_dir.x, -input_dir.y)
		model.rotation.y = lerp_angle(model.rotation.y, target_angle, 1.0 - exp(-TURN_SPEED * delta))
