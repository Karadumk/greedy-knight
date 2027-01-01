extends StaticBody2D
const BREAK_WEIGHT = 4

func _on_sensor_body_entered(body: Node2D) -> void:
	if body.coins >= BREAK_WEIGHT:
		# Disappear now, but wait for the sound to finish before deleting.
		hide()
		$CollisionShape2D.set_deferred("disabled", true)
		$BreakSound.play()
		await $BreakSound.finished
		queue_free()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
