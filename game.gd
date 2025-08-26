extends Node2D

const LASER = preload("res://laser.tscn")
@onready var lasers: Node = $Lasers

func _on_player_laser_fired(loc) -> void:
	var laser = LASER.instantiate()
	laser.global_transform = loc
	lasers.add_child(laser)
