extends Area2D


@export var given_time: float = 20


func on_collected():
	Signals.increase_time.emit(given_time)
	queue_free()


func _ready() -> void:
	body_entered.connect(func(body: CharacterBody2D):
		if body.is_in_group("players"):
			on_collected()
	)
