extends Control


var transitioning: bool = false
var time: float = 0
var elapsed: float = 0

const SECRET_TEXT := "OUR DEVELOPER HAS US IN THE BASEMENT\nKILL SAXATAXA PLEASE TYVM"


@export var time_elapsed_text: Label
@export var time_wasted_text: Label
@export var black: ColorRect

func num_to_str(num: float) -> String:
	var minutes: float = int(floori(num / 60.0))
	var seconds: float = (int(num) % 60)
	return "%02d:%02d" % [minutes, seconds]

func _ready() -> void:
	#var minutes: float = int(floori(time / 60.0))
	#var seconds: float = (int(time) % 60)
	#var time_str: String = "%02d:%02d" % [minutes, seconds]

	#time_text.text = "your time is " + str(time_str)

	$CanvasLayer/TimeElapsed.text += num_to_str(elapsed)
	$CanvasLayer/TimeLeft.text += num_to_str(time)

	MusicManager.play_music($Win)

	transitioning = true

	var tween: Tween = get_tree().create_tween()

	tween.tween_property(black, "modulate:a", 0, 0.5)
	tween.tween_callback(func(): transitioning = false)

	var timer: SceneTreeTimer = get_tree().create_timer(10.0)
	timer.timeout.connect(func():
		transition(func():
			get_tree().change_scene_to_file("res://scenes/title.tscn")))

func _process(delta: float) -> void:
	$Camera2D.position.x += 10 * delta


func transition(callback: Callable):
	if transitioning: return
	transitioning = true

	var tween: Tween = get_tree().create_tween()

	tween.tween_property(black, "color", Color(0, 0, 0, 1), 0.5)
	tween.tween_callback(callback)
