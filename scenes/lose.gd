extends Control


func _process(delta: float):
	$Camera2D.position.x += 15 * delta
