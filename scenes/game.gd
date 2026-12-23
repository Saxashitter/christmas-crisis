extends Node2D


@export var black: ColorRect
@export var player: CharacterBody2D
@export var stage: Node2D


var transitioning: bool = false
var time: float = 20


func time_increase(time: float):
	self.time += time
	print("time increased")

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

func _process(delta: float):
	time = move_toward(time, 0, delta)
	if time == 0:
		transition(func(): get_tree().change_scene_to_file("res://scenes/lose.tscn"))


func _exit_tree() -> void:
	Signals.increase_time.disconnect(time_increase)


func transition(callback: Callable):
	if transitioning: return
	transitioning = true


	var tween: Tween = get_tree().create_tween()


	tween.tween_property(black, "color", Color(0, 0, 0, 1), 0.5)
	tween.tween_callback(callback)
