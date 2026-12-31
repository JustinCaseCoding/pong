extends CharacterBody2D

const SPEED = 500.0

func _ready() -> void:
	print("[DEBUG PROCESS: scene 'ball.tscn' is ready.]")
	velocity = Vector2(-1, randf_range(-0.5, 0.5)).normalized() * SPEED # your cat would love this.
