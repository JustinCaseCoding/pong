extends CharacterBody2D

const SPEED = 400.0

func _ready() -> void:
	print("[DEBUG PROCESS: scene 'ball.tscn' is ready.]")
	randomize()
	velocity = Vector2(-1, randf_range(-1, 1)).normalized() * SPEED # your cat would love this.

func _physics_process(delta: float) -> void:
	var collision := move_and_collide(velocity * delta)
	if collision:
		velocity = velocity.bounce(collision.get_normal())
		if collision.get_collider() is CharacterBody2D:
			velocity.y += randf_range(-100.0, 100.0)
			velocity = velocity.normalized() * SPEED
			print("[DEBUG PROCESS: 'cbody2d' in 'ball.tscn': velocity.y is " + str(velocity.y) + "]")
			
		print("[DEBUG PROCESS: ball collision processed: 'velocity.bounce'.]") # bouncyyyyyyy
