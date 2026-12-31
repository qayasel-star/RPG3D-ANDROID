extends Control
class_name VirtualJoystick

signal direction_changed(value: Vector2)

@export_range(0.0, 0.4, 0.01) var deadzone: float = 0.12
var radius: float = 62.0
var direction := Vector2.ZERO
var finger_index := -1
var knob_offset := Vector2.ZERO
var active := false

func _ready() -> void:
	custom_minimum_size = Vector2(160, 160)
	mouse_filter = Control.MOUSE_FILTER_STOP
	_update_geometry()

func _notification(what: int) -> void:
	if what == NOTIFICATION_RESIZED:
		_update_geometry()

func _update_geometry() -> void:
	var diameter := minf(size.x, size.y)
	if diameter > 0.0:
		radius = diameter * 0.3875
		if active:
			knob_offset = direction * radius
		queue_redraw()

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
	var raw_offset := (point - center).limit_length(radius)
	var raw_strength := raw_offset.length() / maxf(radius, 1.0)
	if raw_strength <= deadzone:
		direction = Vector2.ZERO
		knob_offset = Vector2.ZERO
	else:
		var adjusted_strength := (raw_strength - deadzone) / (1.0 - deadzone)
		direction = raw_offset.normalized() * adjusted_strength
		knob_offset = direction * radius
	direction_changed.emit(direction)
	queue_redraw()

func _draw() -> void:
	var center := size * 0.5
	var knob_radius := minf(size.x, size.y) * 0.16875
	draw_circle(center, radius + 8.0, Color(0.04, 0.08, 0.10, 0.18))
	draw_circle(center, radius, Color(0.10, 0.16, 0.17, 0.42))
	draw_arc(center, radius, 0.0, TAU, 64, Color(0.80, 0.88, 0.78, 0.62), 2.5, true)
	draw_circle(center + knob_offset, knob_radius, Color(0.78, 0.86, 0.76, 0.88))
	draw_arc(center + knob_offset, knob_radius, 0.0, TAU, 48, Color(1.0, 0.96, 0.82, 0.9), 2.0, true)
