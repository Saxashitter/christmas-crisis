class_name EffectsComponent extends Node2D

@onready var target: Node2D = get_parent()


#region Main loop
#endregion


#region Actions


func emit_afterimage(orig_sprite: Sprite2D, duration: float = 0.25):
	var tween: Tween = get_tree().create_tween()
	var sprite: Sprite2D = orig_sprite.duplicate()

	sprite.top_level = true
	sprite.global_position = orig_sprite.global_position

	tween.tween_property(sprite, "global_position", sprite.global_position, duration)
	tween.tween_callback(sprite.queue_free)

	add_child(sprite)
	return sprite


#endregion
