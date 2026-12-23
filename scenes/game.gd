extends Node2D


@export var black: ColorRect
@export var player: CharacterBody2D
@export var stage: Node2D


var transitioning: bool = false
var elapsed: float = 0
var time: float = 20

var win_scene: PackedScene = preload("res://scenes/win.tscn")

func time_increase(gained_time: float):
	time += gained_time


func stage_beat(_player: CharacterBody2D):
	var win_node = win_scene.instantiate()
	win_node.elapsed = elapsed
	win_node.time = time

	transition(func():
		get_tree().change_scene_to_node(win_node)
	)


func _ready():
	var tween: Tween = get_tree().create_tween()
	var camera: Camera2D = player.camera
	var tilemap: TileMapLayer = stage.tilemap

	var map_limits = tilemap.get_used_rect()
	var map_cellsize = tilemap.tile_set.tile_size

	camera.limit_left = int(map_limits.position.x) * int(map_cellsize.x)
	camera.limit_right = int(map_limits.end.x) * int(map_cellsize.x)
	camera.limit_top = int(map_limits.position.y) * int(map_cellsize.y)
	camera.limit_bottom = int(map_limits.end.y) * int(map_cellsize.y)

	transitioning = true

	tween.tween_property(black, "color", Color(0, 0, 0, 0), 0.5)
	tween.tween_callback(func(): transitioning = false)

	Signals.increase_time.connect(time_increase)
	Signals.stage_won.connect(stage_beat)
	MusicManager.play_music($Zipmistletoe)

func _process(delta: float):
	if transitioning: return

	time = move_toward(time, 0, delta)
	elapsed += delta

	if Input.is_action_just_pressed("ui_cancel"):
		transition(func(): get_tree().change_scene_to_file("res://scenes/game.tscn"))

	if time == 0:
		transition(func(): get_tree().change_scene_to_file("res://scenes/lose.tscn"))


func _exit_tree() -> void:
	Signals.increase_time.disconnect(time_increase)
	Signals.stage_won.disconnect(stage_beat)

func transition(callback: Callable):
	if transitioning: return
	transitioning = true


	var tween: Tween = get_tree().create_tween()
	var song_tween: Tween = MusicManager.fade_music(1.5, 0)
	var song: AudioStreamPlayer = MusicManager.cur_audio


	tween.tween_property(black, "color", Color(0, 0, 0, 1), 0.5)
	tween.tween_callback(callback)

	song_tween.tween_callback(func(): song.queue_free())
