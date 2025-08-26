extends CharacterBody2D

var speed = 500

signal laser_fired

func _physics_process(_delta: float) -> void:
	var dir: int = 0
	if Input.is_action_pressed("left"):
		dir -= 1
		pass
	if Input.is_action_pressed("right"):
		dir += 1
		pass
	velocity.x = dir * speed
	move_and_slide()

func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("fire"):
		laser_fired.emit(global_transform)
