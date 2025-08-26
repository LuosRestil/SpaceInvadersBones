extends Area2D

var dir = 1
var speed = 30

func set_dir(new_dir: int):
	dir = new_dir

func _physics_process(_delta):
	position += dir * speed * Vector2.UP
