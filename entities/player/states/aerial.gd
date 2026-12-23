extends State

@export var idle: State
@export var walk: State
@export var jump: State

func enter():
	var player: CharacterBody2D = target
	player.animator.speed_scale = 1
	player.animator.play("fall")

func physics_process(delta: float):
	var player: CharacterBody2D = target


	var direction: int = int(signf(player.get_movement_input()))
	var speed: float = abs(player.velocity.x)

	if direction != 0:
		player.direction = direction

	var acceleration: float = player.metadata.WALK_ACCELERATION
	var input_direction: int = int(player.get_movement_input())

	if input_direction == 0:
		acceleration = 0
	elif input_direction == -direction:
		acceleration *= 2

	player.handle_gravity(delta)
	player.handle_horizontal_movement(
		delta,
		max(speed, player.metadata.WALK_VELOCITY),
		acceleration
	)
	player.move_and_slide()
	if player.handle_jump(delta):
		machine.change(jump)
		return
	player.handle_mistletoe(delta)


	if player.is_on_floor():
		machine.change(idle)
