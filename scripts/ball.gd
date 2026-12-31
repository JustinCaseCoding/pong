extends CharacterBody2D

const SPEED = 100.0

func _ready() -> void:
	print("[DEBUG PROCESS: scene 'ball.tscn' is ready.]")
	velocity = Vector2(-1, randf_range(-0.5, 0.5)).normalized() * SPEED # your cat would love this.
	
func _physics_process(delta: float) -> void:
	var collision := move_and_collide(velocity * delta)
	if collision:
		velocity = velocity.bounce(collision.get_normal())
		print("[DEBUG PROCESS: ball collision processed: 'velocity.bounce'.]") # bouncyyyyyyy
