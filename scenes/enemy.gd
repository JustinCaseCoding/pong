extends CharacterBody2D
@export var ball: CharacterBody2D

const SPEED = 200.0
var last_direction: float = 0.0

func _ready() -> void:
	print("[DEBUG PROCESS: scene 'enemy.tscn' is ready.]")

func _physics_process(_delta: float) -> void:
	var current_direction = sign(ball.position.y - position.y)
	if current_direction != last_direction:
		print("[DEBUG PROCESS: 'cbody2d' in 'enemy.tscn' changed direction in _physics_process().]")
		last_direction = current_direction
	position.y = move_toward(position.y, ball.position.y, SPEED * _delta)
	velocity.x = 0
	move_and_slide()
