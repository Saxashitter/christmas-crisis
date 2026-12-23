extends Area2D


@export var collision_shape: CollisionShape2D


var win_scene: PackedScene = preload("res://scenes/win.tscn")


func on_collision(body: CharacterBody2D):
	if not body.is_in_group("players"): return


	var win_node = win_scene.instantiate()
	win_node.time = get_parent().time

	get_parent().transition(func():
		get_tree().change_scene_to_node(win_node)
	)


func _ready():
	self.body_entered.connect(on_collision)
