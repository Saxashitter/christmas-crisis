extends State

@export var aerial: State
@export var run: State
@export var idle: State
@export var jump: State

func enter():
	var player: CharacterBody2D = target
	var speed: float = abs(player.velocity.x)


	player.direction = player.get_facing_direction()


	if speed >= player.metadata.WALK_VELOCITY:
		machine.change(run)
		return


	player.stop_afterimage()
	player.animator.play("walk")

func physics_process(delta: float):
	var player: CharacterBody2D = target

	var acceleration: float = player.metadata.WALK_ACCELERATION
	var direction: int = player.get_facing_direction()
	if direction == -int(player.get_movement_input()):
		acceleration = player.metadata.DECELERATION

	player.direction = direction

	player.handle_gravity(delta)
	player.handle_horizontal_movement(delta, player.metadata.RUN_VELOCITY, acceleration)
	player.move_and_slide()
	player.handle_mistletoe(delta)
	if player.handle_jump(delta):
		machine.change(jump)
		return


	if not player.is_on_floor():
		machine.change(aerial)

	elif player.velocity.x == 0:
		machine.change(idle)

	elif abs(player.velocity.x) >= player.metadata.WALK_VELOCITY:
		machine.change(run)

func process(_delta: float):
	var player: CharacterBody2D = target
	var speed: float = abs(player.velocity.x)
	var scale: float = speed / 100 # / player.metadata.WALK_VELOCITY

	player.animator.speed_scale = scale
