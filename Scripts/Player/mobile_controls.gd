
extends Control

@export var joystick_radius: float = 90.0
@export var knob_radius: float = 35.0

var move_input := Vector2.ZERO
var touch_index := -1
var joystick_center := Vector2.ZERO
var knob_position := Vector2.ZERO

func _ready():
    set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    joystick_center = Vector2(140, get_viewport_rect().size.y - 140)
    knob_position = joystick_center
    queue_redraw()

func _gui_input(event):
    if event is InputEventScreenTouch:
        if event.pressed and touch_index == -1:
            if event.position.distance_to(joystick_center) <= joystick_radius * 1.8:
                touch_index = event.index
                update_joystick(event.position)
        elif not event.pressed and event.index == touch_index:
            touch_index = -1
            move_input = Vector2.ZERO
            knob_position = joystick_center
            queue_redraw()

    elif event is InputEventScreenDrag and event.index == touch_index:
        update_joystick(event.position)

func update_joystick(touch_position: Vector2):
    var offset = touch_position - joystick_center
    move_input = offset.limit_length(joystick_radius) / joystick_radius
    knob_position = joystick_center + move_input * joystick_radius
    queue_redraw()

func _draw():
    draw_circle(joystick_center, joystick_radius, Color(0.15, 0.15, 0.15, 0.55))
    draw_circle(knob_position, knob_radius, Color(0.8, 0.8, 0.8, 0.85))
