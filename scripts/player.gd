extends CharacterBody2D


const SPEED = 400.0

func _ready() -> void:
	print("[DEBUG PROCESS: scene 'player.tscn' is ready.]")

func _physics_process(_delta: float) -> void:
	var direction := Input.get_axis("ui_up", "ui_down")
	if Input.is_action_just_pressed("ui_up") or Input.is_action_just_pressed("ui_down"):
		print("[DEBUG PROCESS: input was processed.]")
	if direction:
		velocity.y = direction * SPEED
	else:
		velocity.y = move_toward(velocity.y, 0, SPEED) # so your 'player' does not visit america while you dont press a key
	velocity.x = 0
	move_and_slide()
