extends Camera2D

@export
var target : Node2D
# Called when the node enters the scene tree for the first time.

@export var smoothing_speed: float = 2.0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	if target:
		global_position = global_position.lerp(target.global_position, smoothing_speed * delta)
