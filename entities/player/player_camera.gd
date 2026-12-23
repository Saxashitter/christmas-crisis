extends Camera2D


@onready var player: CharacterBody2D = get_parent()


var aiming_direction = 1
var turned_direction = 1
var target_offset = 80
var turn_timer = 0

#region Main loop


func _ready():
	aiming_direction = player.get_facing_direction()
	turned_direction = aiming_direction

	#target_offset *= aiming_direction

	offset.x = target_offset * aiming_direction
	

func _process(delta: float):
	var direction = 0
	if abs(player.velocity.x) > player.metadata.WALK_VELOCITY:
		direction = player.get_facing_direction()

	if direction != aiming_direction:
		if turned_direction != direction:
			turn_timer = 1.0 if direction != 0 else delta
		else:
			turn_timer = 0.0

		aiming_direction = direction

	if turn_timer > 0:
		turn_timer = move_toward(turn_timer, 0, delta)
		if turn_timer == 0:
			turned_direction = aiming_direction
			#target_offset *= -1

	offset.x = move_toward(offset.x, target_offset * turned_direction, delta * 40)
#endregion
