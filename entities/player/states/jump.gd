extends "res://entities/player/states/aerial.gd"

@export var aerial: State

func enter():
	var player: CharacterBody2D = target
	player.animator.speed_scale = 1
	player.animator.play("jump")
	player.play_jump()

func physics_process(delta: float):
	var player: CharacterBody2D = target

	super(delta)

	if machine.current != self: return

	if player.velocity.y >= 0:
		machine.change(aerial)
	elif player.get_jump_input() == false:
		if player.velocity.y < 0:
			player.velocity.y /= 2

		machine.change(aerial)
