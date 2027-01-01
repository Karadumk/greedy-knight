extends Area2D

signal escaped

const COINS_NEEDED = 4


func _on_body_entered(body: Node2D) -> void:
	if body.coins >= COINS_NEEDED:
		escaped.emit()
