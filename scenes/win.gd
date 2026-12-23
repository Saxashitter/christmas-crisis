extends Control


var time: float = 0


@export var time_text: Label

func _ready() -> void:
	var minutes: float = int(floori(time / 60.0))
	var seconds: float = (int(time) % 60)
	var time_str: String = "%02d:%02d" % [minutes, seconds]

	time_text.text = "your time is " + str(time_str)


func _process(delta: float):
	$Camera2D.position.x += 10 * delta
