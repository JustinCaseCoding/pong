extends CharacterBody2D
@export var ball: CharacterBody2D

const SPEED = 400.0

func _ready() -> void:
	print("[DEBUG PROCESS: scene 'enemy.tscn' is ready.]")

func _physics_process(_delta: float) -> void:
	position.y = move_toward(position.y, ball.position.y, SPEED * _delta)
	velocity.x = 0
	move_and_slide()
