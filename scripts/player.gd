extends CharacterBody2D

@export
var speed = 100

@onready var animated_sprite : AnimatedSprite2D = $AnimatedSprite2D

func _physics_process(delta: float) -> void:
	var direction = Input.get_vector("move_left","move_right", "move_up", "move_down")
	
	velocity = speed * direction
	move_and_slide()
	update_animation(direction)
	

func update_animation(input_vector: Vector2):
	if input_vector != Vector2.ZERO:
		if input_vector.y > 0: 
			animated_sprite.play("go_down")
		elif input_vector.y < 0:
			animated_sprite.play("go_up")
		elif input_vector.x > 0: 
			animated_sprite.play("go_right")
		elif input_vector.x < 0:
			animated_sprite.play("go_left")
	else: animated_sprite.play("idle")
	
