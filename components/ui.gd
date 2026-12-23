extends Control

@export var player: CharacterBody2D
@export var game: Node2D

@export var time_label: Label
@export var mistletoe_label: Label

const MISTLETOE_TEXT := "MISTLETOE TOSSES: "
const TIME_TEXT := "TIME LEFT: "

func _process(delta: float):
	var time: float = game.time
	var minutes: float = int(floori(time / 60.0))
	var seconds: float = (int(time) % 60)

	var time_str: String = TIME_TEXT + ("%02d:%02d" % [minutes, seconds])
	var mistletoe_str: String = MISTLETOE_TEXT + str(player.mistletoe_tosses)

	time_label.text = time_str
	mistletoe_label.text = mistletoe_str
