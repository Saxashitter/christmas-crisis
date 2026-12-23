extends CharacterBody2D


const SPEED := 360
const RETURNING_SPEED := 700
const RETURNING_ACCELERATION := 800
const REFERENCE_RATE := 60
const RETURN_TIME := 2
const DEBOUNCE_TIME := 0.1
const BOUNCE_SPEED_CAP := 700
const LAUNCH_SPEED := 1200


var run_signal: bool = false
var returning: bool = false
var bounced: bool = false
var player: CharacterBody2D
var timer: SceneTreeTimer
var launched: State


@export var collection_area: Area2D


#region Main loop


func _ready() -> void:
	timer = get_tree().create_timer(DEBOUNCE_TIME)

	timer.timeout.connect(on_timer_timeout)


func _physics_process(delta: float) -> void:
	if returning:
		global_position = global_position.move_toward(player.global_position, RETURNING_SPEED * delta)
		velocity = Vector2()
	else:
		#velocity.x = move_toward(velocity.x, 0, RETURNING_ACCELERATION * delta)
		velocity = velocity.move_toward(Vector2(), RETURNING_ACCELERATION * delta)

	var orig_velocity: Vector2 = velocity
	if move_and_slide():
		var collision: KinematicCollision2D = get_last_slide_collision()
		var normal: Vector2 = collision.get_normal()
		var reflection: Vector2 = normal.reflect(orig_velocity.normalized()) * orig_velocity.length() 

		if orig_velocity.length() > 0:
			bounced = true
			velocity = reflection
			if velocity.length() > BOUNCE_SPEED_CAP:
				velocity = velocity.normalized() * BOUNCE_SPEED_CAP
			if timer.time_left > 0:
				timer.timeout.disconnect(on_timer_timeout)
				on_timer_timeout()


#endregion


#region Signals


func on_timer_timeout():
	run_signal = true

	for body in collection_area.get_overlapping_bodies():
		on_mistletoe_area_collision(body)

func on_mistletoe_area_collision(body: Node2D) -> void:
	if not run_signal: return
	if body.is_in_group("players"):
		if returning:
			reclaim_mistletoe()

		#elif not bounced or velocity.length() < 200:
		else:
			bounce_player()

		# old launch behavior, restore this if you want
		#else:
		#	launch_player()

	elif body.is_in_group("enemies"):
		pass


#endregion


#region Actions


func toss(direction: Vector2 = Vector2(1, 0)):
	var return_timer = get_tree().create_timer(RETURN_TIME)


	velocity = direction * SPEED
	velocity.x += player.velocity.x

	await return_timer.timeout
	return_to_player()
	# effects here


func return_to_player():
	var vector: Vector2 = Vector2.from_angle(get_angle_to(player.global_position))
	velocity = vector * RETURNING_SPEED
	set_collision_mask_value(1, false)
	#set_collision_laye_value(1, false)
	returning = true


func bounce_player():
	var velocity: float = player.metadata.MISTLETOE_LAUNCH_VELOCITY
	var tosses: int = min(player.mistletoe_tosses + 1, player.metadata.MISTLETOE_TIMES)
	player.play_bounce()


	velocity -= player.metadata.MISTLETOE_LAUNCH_DECREMENT_VELOCITY * (player.metadata.MISTLETOE_TIMES - tosses)


	if player.velocity.y > velocity/2:
		player.velocity.y = velocity
	else:
		player.velocity.y += velocity/2


	queue_free()

func reclaim_mistletoe():
	player.mistletoe = null
	queue_free()

func launch_player():
	var launch_velocity: Vector2
	launch_velocity.x += LAUNCH_SPEED * signf(player.global_position.x - global_position.x)
	launch_velocity.y -= 500

	player.velocity = launch_velocity

	player.machine.change(launched)


#endregion
