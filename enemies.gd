extends Node2D

signal enemy_destroyed

@onready var timer: Timer = $Timer
const ENEMY = preload("res://enemy.tscn")
const COLS := 11
const ROWS := 5
const HORIZ_GAP := 100
const VERT_GAP := 75
const WIDTH := (COLS - 1) * HORIZ_GAP + 64
const HORIZ_STEP := 25
const VERT_STEP := 25
var screen_size: float 
var dir = 1

func _ready() -> void:
	screen_size = get_viewport_rect().size.x
	for i in ROWS:
		for j in COLS:
			spawn_enemy(i, j)
	
func spawn_enemy(row: int, col: int) -> void:
	var enemy = ENEMY.instantiate()
	enemy.position = Vector2(HORIZ_GAP * col, VERT_GAP * row)
	enemy.destroyed.connect(_on_enemy_destroyed)
	add_child(enemy)
	
func _on_enemy_destroyed() -> void:
	timer.wait_time *= .95
	enemy_destroyed.emit()

func _on_timer_timeout() -> void:
	var old_pos = position
	position.x += HORIZ_STEP * dir
	if enemies_out_of_range():
		position = old_pos
		dir *= -1
		position.y += VERT_STEP
		
func enemies_out_of_range() -> bool:
	for child in get_children():
		if child is Area2D and (
			child.global_position.x < 32 or 
			child.global_position.x > screen_size - 32
		):
			return true
	return false
	
