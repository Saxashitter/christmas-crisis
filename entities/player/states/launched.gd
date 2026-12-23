extends State

var bounces: int = 1

@export var aerial: State

func enter():
	var player: CharacterBody2D = target

	bounces = 1

	player.animator.play("fall")
	player.animator.speed_scale = 1


func process(delta: float):
	var player: CharacterBody2D = target
	var sprite: Sprite2D = player.sprite

	sprite.rotate(deg_to_rad(800 * delta))

func physics_process(delta: float):
	var player: CharacterBody2D = target
	var orig_velocity: Vector2 = player.velocity

	player.handle_gravity(delta, player.get_gravity())
	if player.move_and_slide():
		var collision: KinematicCollision2D = player.get_last_slide_collision()
		var normal: Vector2 = collision.get_normal()

		player.velocity = orig_velocity.bounce(normal) * 0.7
		if bounces:
			bounces -= 1
		else:
			machine.change(aerial)
		pass

func exit():
	var player: CharacterBody2D = target

	player.sprite.rotation = 0
