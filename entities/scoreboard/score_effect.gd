extends Node2D

const TIME_TEXT = "%02d SECS!!"

@export var time: float = 15

func _ready():
	$Label2.text = TIME_TEXT % [time]

	var tween: Tween = get_tree().create_tween()

	tween.tween_property(self, "global_position", global_position - Vector2(0, 15), 0.5)
	tween.tween_callback(queue_free)
