extends Node


var cur_audio: AudioStreamPlayer
var cur_name: String = "unknown"


func play_music(new_audio: AudioStreamPlayer, name: String = "unknown"):
	new_audio.reparent(self)

	cur_audio = new_audio
	cur_audio.play()

	cur_name = name


func fade_music(seconds: float = 1, volume: float = 0):
	var tween: Tween = get_tree().create_tween()
	tween.tween_property(cur_audio, "volume_linear", volume, seconds)

	return tween
