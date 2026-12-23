extends CharacterBody2D


const JUMP_INPUT = "jump"
const LEFT_INPUT = "left"
const RIGHT_INPUT = "right"
const TOSS_INPUT = "toss"

var mistletoe_node = preload("res://entities/player/mistletoe/PlayerMistletoe.tscn")

@export var machine: StateMachine
@export var metadata: PlayerMetadata
@export var effects: EffectsComponent
@export var sprite: Sprite2D
@export var animator: AnimationPlayer
@export var camera: Camera2D
@export var afterimage_timer: Timer

@export var bounce_sfx: AudioStreamPlayer
@export var jump_sfx: AudioStreamPlayer
@export var step_sfx: AudioStreamPlayer
@export var toss_sfx: AudioStreamPlayer

#  simple wrapper functions cause im lazy

func range_num(min_num: float, max_num: float):
	return min_num + (max_num - min_num) * randf()

func play_bounce():
	bounce_sfx.play()
func play_jump():
	jump_sfx.pitch_scale = range_num(0.8, 1.2)
	jump_sfx.play()
func play_step():
	step_sfx.pitch_scale = range_num(0.75, 1.25)
	step_sfx.play()
func play_toss():
	toss_sfx.pitch_scale = range_num(0.9, 1.1)
	toss_sfx.play()

var mistletoe: CharacterBody2D
var jump_leniency: float = 0.0
var double_jumped: bool = false
var afterimage_time: float = 0

var mistletoe_cooldown: float = 0
var mistletoe_tosses: int = 0

var direction: int = -1:
	set(value):
		if value == 0: value = 1

		if direction == -value:
			sprite.scale.x *= -1
			#sprite.flip_h = not sprite.flip_h

		direction = value


#region Main loop


func _ready() -> void:
	mistletoe_tosses = metadata.MISTLETOE_TIMES
	afterimage_timer.timeout.connect(on_timer_timeout)
	add_to_group("players")


func _physics_process(delta: float) -> void:
	#effects.emit_afterimage($Sprite2D)
	machine.call_state_func("physics_process", [delta])


func _process(delta: float) -> void:
	machine.call_state_func("process", [delta])


#endregion


#region Input Checks


func get_movement_input() -> float:
	return Input.get_axis(LEFT_INPUT, RIGHT_INPUT)


func get_jump_tap_input() -> bool:
	return Input.is_action_just_pressed(JUMP_INPUT)


func get_jump_input() -> bool:
	return Input.is_action_pressed(JUMP_INPUT)


func get_toss_tap_input() -> bool:
	return Input.is_action_just_pressed(TOSS_INPUT)


#endregion

#region Checks


func get_facing_direction() -> int:
	return int(signf(velocity.x))


#endregion

#region Actions


func start_afterimage(time: float = 0.1, alpha_time: float = 0.025):
	afterimage_time = alpha_time
	print(alpha_time)
	afterimage_timer.start(time)

func stop_afterimage():
	afterimage_timer.stop()

func on_timer_timeout():
	print("loop")

	var duration: float = afterimage_time
	var afterimage_sprite: Sprite2D = effects.emit_afterimage(sprite, duration)
	var tween: Tween = get_tree().create_tween()

	afterimage_sprite.modulate = Color(0, 0.75, 0, 1)

	tween.tween_property(afterimage_sprite, "modulate:a", 0, duration)


func jump(vel: float = metadata.JUMP_VELOCITY):
	var normal: Vector2 = Vector2(0, -1)
	if is_on_floor():
		normal = get_floor_normal()
	var new_velocity: Vector2 = get_real_velocity()
	var jump_velocity: Vector2 = normal * -vel

	new_velocity.x += jump_velocity.x / 2
	new_velocity.y = jump_velocity.y

	velocity = new_velocity


func hurt(): pass
func die(): pass


func toss_mistletoe():
	play_toss()

	var new_mistletoe: CharacterBody2D = mistletoe_node.instantiate()
	add_child(new_mistletoe)

	new_mistletoe.top_level = true
	new_mistletoe.global_position = global_position
	new_mistletoe.player = self
	new_mistletoe.toss(Vector2(direction, 0))
	mistletoe_cooldown = metadata.MISTLETOE_COOLDOWN_TIME

	mistletoe = new_mistletoe
#endregion

#region Handlers


func handle_gravity(delta: float, gravity: Vector2 = get_gravity()):
	if not is_on_floor():
		velocity += gravity * delta


func handle_jump(delta: float) -> bool:
	if is_on_floor():
		jump_leniency = metadata.JUMP_LENIENCY_TIME
		double_jumped = false
	else:
		jump_leniency = move_toward(jump_leniency, 0, delta)

	var can_jump: bool = false
	var double_jumping: bool = false

	if jump_leniency > 0:
		can_jump = true

	elif not double_jumped:
		double_jumping = true
		can_jump = true

	if can_jump and get_jump_tap_input():
		if double_jumping:
			double_jumped = true
		else:
			jump_leniency = 0

		jump()
		return true
	return false


func handle_horizontal_movement(
	delta: float,
	speed: float = metadata.WALK_VELOCITY,
	acceleration: float = metadata.WALK_ACCELERATION,
):
	var input_direction: float = get_movement_input()

	if input_direction != 0:
		velocity.x = move_toward(velocity.x, speed * input_direction, acceleration * delta)
	else:
		velocity.x = move_toward(velocity.x, 0, acceleration * delta)

func handle_mistletoe(delta: float):
	# first we handle this shit
	if is_on_floor(): # and not mistletoe:
		mistletoe_tosses = metadata.MISTLETOE_TIMES
		if mistletoe:
			mistletoe_tosses -= 1

	if mistletoe: return

	if mistletoe_cooldown > 0:
		mistletoe_cooldown = move_toward(mistletoe_cooldown, 0, delta)
		return

	if mistletoe_tosses <= 0: return
	if not get_toss_tap_input(): return
	mistletoe_tosses -= 1

	toss_mistletoe()

#endregion
