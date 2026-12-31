extends CharacterBody3D

@export var move_speed: float = 5.2
@export var acceleration: float = 18.0
@export var gravity: float = 20.0
@export var turn_speed: float = 10.0

var move_input := Vector2.ZERO
var animation_clock := 0.0

func _physics_process(delta: float) -> void:
	var input_dir := move_input
	if Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_UP):
		input_dir.y -= 1.0
	if Input.is_key_pressed(KEY_S) or Input.is_key_pressed(KEY_DOWN):
		input_dir.y += 1.0
	if Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT):
		input_dir.x -= 1.0
	if Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT):
		input_dir.x += 1.0
	input_dir = input_dir.limit_length(1.0)

	var camera := get_viewport().get_camera_3d()
	var forward := Vector3.FORWARD
	var right := Vector3.RIGHT
	if camera:
		forward = -camera.global_transform.basis.z
		right = camera.global_transform.basis.x
		forward.y = 0.0
		right.y = 0.0
		forward = forward.normalized()
		right = right.normalized()
	var direction := (right * input_dir.x - forward * input_dir.y).normalized()
	velocity.x = move_toward(velocity.x, direction.x * move_speed, acceleration * delta)
	velocity.z = move_toward(velocity.z, direction.z * move_speed, acceleration * delta)
	if not is_on_floor():
		velocity.y -= gravity * delta
	else:
		velocity.y = -0.12

	if direction.length_squared() > 0.01:
		var target_angle := atan2(direction.x, direction.z)
		$Visual.rotation.y = lerp_angle($Visual.rotation.y, target_angle, turn_speed * delta)
	move_and_slide()

func _process(delta: float) -> void:
	animation_clock += delta
	var moving := Vector2(velocity.x, velocity.z).length() > 0.35
	var swing := sin(animation_clock * (9.0 if moving else 2.0))
	var amount := 0.48 if moving else 0.045
	$Visual/LeftLeg.rotation.x = swing * amount
	$Visual/RightLeg.rotation.x = -swing * amount
	$Visual/LeftArm.rotation.x = -swing * amount * 0.8
	$Visual/RightArm.rotation.x = swing * amount * 0.8
	$Visual/Body.position.y = 0.93 + (abs(swing) * 0.035 if moving else sin(animation_clock * 2.0) * 0.018)
	$Visual/Head.position.y = 1.75 + (abs(swing) * 0.025 if moving else 0.0)

func set_move_input(value: Vector2) -> void:
	move_input = value
