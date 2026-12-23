extends Control

const DURATION: float = 7
const FADE: float = 0.5


func _ready():
	MusicManager.play_music($Clairdesoftware)
	var song: AudioStreamPlayer = MusicManager.cur_audio

	var tween: Tween = get_tree().create_tween()

	$Label.modulate.a = 0
	tween.tween_property($Label, "modulate:a", 1, FADE)

	var timer: SceneTreeTimer = get_tree().create_timer(DURATION)
	await timer.timeout

	var new_tween: Tween = get_tree().create_tween()

	print("ok")
	new_tween.tween_property($Label, "modulate:a", 0, FADE)
	new_tween.tween_callback(func():
		song.queue_free()
		get_tree().change_scene_to_file("res://scenes/title.tscn"))
