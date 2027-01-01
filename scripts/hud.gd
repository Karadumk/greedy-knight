extends CanvasLayer
@onready var label := $CoinLabel


func _ready() -> void:
	await get_tree().create_timer(5.0).timeout
	$GoalLabel.visible = false


func _on_player_coins_changed(total: int) -> void:
	label.text = "Coins: " + str(total)


func _on_door_escaped() -> void:
	$WinLabel.visible = true
	$WinSound.play()
