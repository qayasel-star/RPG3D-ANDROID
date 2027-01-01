extends Control
class_name TopDownJoystick

signal direction_changed(value: Vector2)

var finger_id := -1
var direction := Vector2.ZERO
var radius := 58.0

func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_STOP
	custom_minimum_size = Vector2(164, 164)
	queue_redraw()

func _gui_input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		if event.pressed and finger_id == -1:
			finger_id = event.index
			_update(event.position)
		elif not event.pressed and event.index == finger_id:
			_release()
	elif event is InputEventScreenDrag and event.index == finger_id:
		_update(event.position)
	elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed and finger_id == -1:
			finger_id = 0
			_update(event.position)
		elif not event.pressed and finger_id == 0:
			_release()
	elif event is InputEventMouseMotion and finger_id == 0 and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		_update(event.position)

func _update(point: Vector2) -> void:
	var offset := (point - size * 0.5).limit_length(radius)
	direction = offset / radius
	direction_changed.emit(direction)
	queue_redraw()

func _release() -> void:
	finger_id = -1
	direction = Vector2.ZERO
	direction_changed.emit(direction)
	queue_redraw()

func _draw() -> void:
	var center := size * 0.5
	draw_circle(center, 68, Color(0.08, 0.12, 0.10, 0.42))
	draw_arc(center, 68, 0, TAU, 48, Color(0.83, 0.78, 0.61, 0.78), 3)
	draw_circle(center + direction * radius, 29, Color(0.79, 0.72, 0.54, 0.92))
	draw_arc(center + direction * radius, 29, 0, TAU, 32, Color("#fff0c8"), 2)
