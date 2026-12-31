extends Control
class_name VirtualJoystick

signal direction_changed(value: Vector2)

@export var radius: float = 62.0
var direction: Vector2 = Vector2.ZERO
var finger_index: int = -1
var knob_offset: Vector2 = Vector2.ZERO

func _ready() -> void:
	custom_minimum_size = Vector2(160, 160)
	mouse_filter = Control.MOUSE_FILTER_STOP

func _gui_input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		if event.pressed and finger_index == -1:
			finger_index = event.index
			_update_direction(event.position)
		elif not event.pressed and event.index == finger_index:
			finger_index = -1
			_set_direction(Vector2.ZERO)
	elif event is InputEventScreenDrag and event.index == finger_index:
		_update_direction(event.position)
	elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			finger_index = 0
			_update_direction(event.position)
		else:
			finger_index = -1
			_set_direction(Vector2.ZERO)
	elif event is InputEventMouseMotion and finger_index == 0 and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		_update_direction(event.position)

func _update_direction(point: Vector2) -> void:
	var center := size * 0.5
	var offset := point - center
	knob_offset = offset.limit_length(radius)
	_set_direction(knob_offset / radius)
	queue_redraw()

func _set_direction(value: Vector2) -> void:
	direction = value
	direction_changed.emit(direction)
	queue_redraw()

func _draw() -> void:
	var center := size * 0.5
	draw_circle(center, radius, Color(0.04, 0.08, 0.12, 0.34))
	draw_arc(center, radius, 0.0, TAU, 64, Color(0.85, 0.91, 0.96, 0.55), 3.0)
	draw_circle(center + knob_offset, 27.0, Color(0.78, 0.88, 0.96, 0.78))
	draw_arc(center + knob_offset, 27.0, 0.0, TAU, 48, Color(1, 1, 1, 0.75), 2.0)
