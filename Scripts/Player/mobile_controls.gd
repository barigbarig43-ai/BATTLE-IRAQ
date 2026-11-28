extends Node

var move_input := Vector2.ZERO
var look_input := Vector2.ZERO

func set_movement_input(value: Vector2):
    move_input = value.limit_length(1.0)

func set_look_input(value: Vector2):
    look_input = value

func reset_look_input():
    look_input = Vector2.ZERO
