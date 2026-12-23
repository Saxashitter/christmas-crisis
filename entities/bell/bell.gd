extends Area2D


@export var given_time: float = 20


var elapsed: float = 0

func on_collected():
	Signals.increase_time.emit(given_time)
	queue_free()


func _ready() -> void:
	body_entered.connect(func(body: CharacterBody2D):
		if body.is_in_group("players"):
			on_collected()
	)


func _process(delta: float):
	elapsed += delta

	var duration: float = 0.5

	$Sprite2D.offset.y = (1 + cos(elapsed * 2)) * -5

	var sprite: Sprite2D = $EffectsComponent.emit_afterimage($Sprite2D, duration)
	var tween: Tween = get_tree().create_tween()

	sprite.modulate = Color(0.75, 0.75, 0.75, 0.75)
	tween.tween_property(sprite, "modulate:a", 0, duration)
