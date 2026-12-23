extends Control


var transitioning: bool = false
var time: float = 0


@export var black: ColorRect


func _ready() -> void:
	transitioning = true

	var tween: Tween = get_tree().create_tween()

	tween.tween_property(black, "modulate:a", 0, 0.5)
	tween.tween_callback(func(): transitioning = false)


func _physics_process(_delta: float):
	if transitioning: return
	if not Input.is_action_just_pressed("ui_accept"): return

	transition(func():
		get_tree().change_scene_to_file("res://scenes/title.tscn"))

func _process(delta: float) -> void:
	$Camera2D.position.x += 10 * delta


func transition(callback: Callable):
	if transitioning: return
	transitioning = true

	var tween: Tween = get_tree().create_tween()

	tween.tween_property(black, "modulate:a", 1, 0.5)
	tween.tween_callback(callback)
