
extends Node

var move_input := Vector2.ZERO
var joystick_radius: float = 90.0
var touch_index := -1
var joystick_center := Vector2(140, 580)

func _input(event):
    if event is InputEventScreenTouch:
        if event.pressed and touch_index == -1:
            if event.position.distance_to(joystick_center) <= joystick_radius * 1.8:
                touch_index = event.index
                update_joystick(event.position)
        elif not event.pressed and event.index == touch_index:
            touch_index = -1
            move_input = Vector2.ZERO

    elif event is InputEventScreenDrag and event.index == touch_index:
        update_joystick(event.position)

func update_joystick(touch_position: Vector2):
    var offset = touch_position - joystick_center
    move_input = offset.limit_length(joystick_radius) / joystick_radius
