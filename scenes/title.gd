extends Control

@export var camera: Camera2D
@export var black: ColorRect


var transitioning: bool = false
var game_scene: PackedScene = preload("res://scenes/game.tscn")
var settings_scene: PackedScene = preload("res://scenes/credits.tscn")


func _ready():
	var tween: Tween = get_tree().create_tween()
	transitioning = true

	if MusicManager.cur_name != "title":
		MusicManager.play_music($WeWishYouATerribleChristmas, "title")

	tween.tween_property(black, "color", Color(0, 0, 0, 0), 0.5)
	tween.tween_callback(func(): transitioning = false)

	$CanvasLayer/VBoxContainer/Play.grab_focus.call_deferred()

func transition(callback: Callable, remove_song: bool = false):
	if transitioning: return
	transitioning = true

	var tween: Tween = get_tree().create_tween()
	var song: AudioStreamPlayer = MusicManager.cur_audio

	tween.tween_property(black, "color", Color(0, 0, 0, 1), 0.5)
	tween.tween_callback(callback)

	if remove_song:
		var song_tween: Tween = MusicManager.fade_music(1.5, 0)
		song_tween.tween_callback(song.queue_free)

func _on_play_pressed() -> void:
	transition(func():
		get_tree().change_scene_to_packed(game_scene), true)


func _process(delta: float):
	camera.position.x += 50 * delta


func _on_settings_pressed() -> void:
	transition(func():
		get_tree().change_scene_to_packed(settings_scene))
