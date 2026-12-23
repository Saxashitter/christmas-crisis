extends Area2D


@export var given_time: float = 20


var score_effect_node: PackedScene = preload("res://entities/scoreboard/score_effect.tscn")

var elapsed: float = 0

func on_collected():
	Signals.increase_time.emit(given_time)

	var score: Node2D = score_effect_node.instantiate()
	score.time = given_time
	score.global_position = global_position
	score.top_level = true

	get_parent().add_child(score)

	var bell_sfx: AudioStreamPlayer = $Bell
	bell_sfx.reparent(get_parent())
	bell_sfx.play()

	queue_free()


func _ready() -> void:
	body_entered.connect(func(body: CharacterBody2D):
		if body.is_in_group("players"):
			on_collected()
	)
