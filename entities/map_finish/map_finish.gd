extends StaticBody2D


func on_collision(body: CharacterBody2D):
	if not body.is_in_group("players"): return


	Signals.stage_won.emit(body)


func _ready():
	$Area2D.body_entered.connect(on_collision)
