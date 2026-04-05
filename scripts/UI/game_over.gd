extends Node2D
signal restart

func _on_button_button_up() -> void:
	restart.emit()
