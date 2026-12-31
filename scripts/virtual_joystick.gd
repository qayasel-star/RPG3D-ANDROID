extends Control
class_name VirtualJoystick

signal direction_changed(value: Vector2)

@export var radius: float = 62.0
var direction := Vector2.ZERO
var finger_index := -1
var knob_offset := Vector2.ZERO
var active := false

func _ready() -> void:
	custom_minimum_size = Vector2(160, 160)
	mouse_filter = Control.MOUSE_FILTER_STOP

func _gui_input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		if event.pressed and finger_index == -1:
			finger_index = event.index
			active = true
			_update_direction(event.position)
		elif not event.pressed and event.index == finger_index:
			_release()
	elif event is InputEventScreenDrag and event.index == finger_index:
		_update_direction(event.position)
	elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed and finger_index == -1:
			finger_index = 0
			active = true
			_update_direction(event.position)
		elif not event.pressed and finger_index == 0:
			_release()
	elif event is InputEventMouseMotion and finger_index == 0 and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		_update_direction(event.position)

func _release() -> void:
	finger_index = -1
	active = false
	knob_offset = Vector2.ZERO
	direction = Vector2.ZERO
	direction_changed.emit(direction)
	queue_redraw()

func _update_direction(point: Vector2) -> void:
	var center := size * 0.5
	knob_offset = (point - center).limit_length(radius)
	direction = knob_offset / radius
	direction_changed.emit(direction)
	queue_redraw()

func _draw() -> void:
	var center := size * 0.5
	draw_circle(center, radius + 8.0, Color(0.04, 0.08, 0.10, 0.18))
	draw_circle(center, radius, Color(0.10, 0.16, 0.17, 0.42))
	draw_arc(center, radius, 0.0, TAU, 64, Color(0.80, 0.88, 0.78, 0.62), 2.5, true)
	draw_circle(center + knob_offset, 27.0, Color(0.78, 0.86, 0.76, 0.88))
	draw_arc(center + knob_offset, 27.0, 0.0, TAU, 48, Color(1.0, 0.96, 0.82, 0.9), 2.0, true)
