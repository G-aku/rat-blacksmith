extends Camera3D

@export var target: Node3D
@export var height_offset: float = 1.0

var target_position: Vector3 = Vector3.ZERO

func _ready() -> void:
	if target:
		target_position = target.global_position

func _process(delta: float) -> void:
	if target:
		target_position = lerp(target_position, target.global_position, delta * 5)
		look_at(target_position + Vector3.UP * height_offset)
