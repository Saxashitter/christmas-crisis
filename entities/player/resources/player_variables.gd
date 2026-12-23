class_name PlayerMetadata extends Resource

@export_category("Information")

@export var CHARACTER_NAME := "Elvin Elfie"


@export_category("Gameplay")
@export_group("Velocity")

@export var WALK_VELOCITY := 250.0
@export var RUN_VELOCITY := 500.0
@export var DRIFT_VELOCITY := 100.0
@export var JUMP_VELOCITY := -400.0
@export var MISTLETOE_LAUNCH_VELOCITY := -400.0
@export var MISTLETOE_LAUNCH_DECREMENT_VELOCITY := -100.0


@export_group("Acceleration")

@export var WALK_ACCELERATION := 800.0
@export var RUN_ACCELERATION := 200.0

@export var DECELERATION := 1300.0

@export_group("Timing")

@export var JUMP_LENIENCY_TIME := 0.25
@export var MISTLETOE_TIMES := 3
@export var MISTLETOE_COOLDOWN_TIME := 0.4
