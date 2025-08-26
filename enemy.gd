extends Area2D

signal destroyed

func _on_area_entered(area: Area2D) -> void:
	area.queue_free()
	destroyed.emit()
	queue_free()
