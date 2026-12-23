extends State

@export var aerial: State
@export var jump: State
@export var walk: State

func enter():
	var player: CharacterBody2D = target
	var speed: float = abs(player.velocity.x)


	if speed > 0:
		print("walking?")
		machine.change(walk)
		return

	player.stop_afterimage()
	player.animator.speed_scale = 1
	player.animator.play("idle")

func physics_process(delta: float):
	var player: CharacterBody2D = target


	player.handle_gravity(delta)
	player.handle_horizontal_movement(delta)
	player.move_and_slide()
	player.handle_mistletoe(delta)
	if player.handle_jump(delta):
		machine.change(jump)
		return


	if not player.is_on_floor() and machine.current == self:
		machine.change(aerial)
	elif player.velocity.x != 0:
		machine.change(walk)
