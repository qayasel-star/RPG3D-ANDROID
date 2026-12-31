extends CharacterBody3D

@export var move_speed: float = 5.2
@export var acceleration: float = 18.0
@export var gravity: float = 20.0
@export var turn_speed: float = 10.0

var move_input := Vector2.ZERO
var animation_clock := 0.0
var gait_phase := 0.0
var gait_blend := 0.0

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
	var planar_speed := Vector2(velocity.x, velocity.z).length()
	var moving := planar_speed > 0.35
	var speed_ratio := clamp(planar_speed / move_speed, 0.0, 1.25)
	gait_blend = move_toward(gait_blend, 1.0 if moving else 0.0, delta * 4.5)
	if moving:
		gait_phase += delta * lerp(7.0, 12.5, speed_ratio)
	var swing := sin(gait_phase)
	var stride := 0.52 * speed_ratio * gait_blend
	var idle_breath := sin(animation_clock * 2.1)
	$Visual/LeftLeg.rotation.x = swing * stride
	$Visual/RightLeg.rotation.x = -swing * stride
	$Visual/LeftArm.rotation.x = -swing * stride * 0.78 - 0.06
	$Visual/RightArm.rotation.x = swing * stride * 0.78 - 0.06
	$Visual/LeftArm.rotation.z = lerp(-0.22, -0.12, speed_ratio * gait_blend) + sin(animation_clock * 1.25) * 0.012 * (1.0 - gait_blend)
	$Visual/RightArm.rotation.z = lerp(0.22, 0.12, speed_ratio * gait_blend) - sin(animation_clock * 1.25) * 0.012 * (1.0 - gait_blend)
	$Visual/Body.position.y = 0.93 + (abs(swing) * 0.045 * speed_ratio) + idle_breath * 0.012
	$Visual/Body.rotation.z = -sign(velocity.x) * min(speed_ratio * 0.055, 0.055) if moving else sin(animation_clock * 0.7) * 0.008
	$Visual/Body.rotation.x = sin(animation_clock * 1.05) * 0.009 + (speed_ratio * 0.018 * gait_blend)
	$Visual.rotation.z = lerp($Visual.rotation.z, -swing * 0.035 * speed_ratio, delta * 5.0)
	$Visual.rotation.x = lerp($Visual.rotation.x, -speed_ratio * 0.025, delta * 4.0)
	$Visual/Head.position.y = 1.75 + (abs(swing) * 0.025 * speed_ratio) + idle_breath * 0.008
	$Visual/Backpack.rotation.x = sin(gait_phase - 0.35) * 0.055 * speed_ratio
	$Visual/Cape.rotation.x = 0.10 + sin(animation_clock * 3.2 + gait_phase) * (0.07 + speed_ratio * 0.11)
	$Visual/Cape.rotation.z = sin(animation_clock * 2.0 + gait_phase * 0.35) * (0.025 + speed_ratio * 0.025)
	$Visual/Head.rotation.x = sin(animation_clock * 0.85) * 0.018 + (swing * 0.025 * speed_ratio)
	$Visual/Head.rotation.y = sin(animation_clock * 0.48) * 0.035 + sin(gait_phase * 0.5) * 0.018 * gait_blend
	$Visual/Head.rotation.z = sin(animation_clock * 0.9) * 0.008
	$Visual/LeftGlove.rotation.x = sin(gait_phase + 0.4) * 0.12 * speed_ratio
	$Visual/RightGlove.rotation.x = -sin(gait_phase + 0.4) * 0.12 * speed_ratio
	$Visual/LeftLeg.rotation.z = lerp($Visual/LeftLeg.rotation.z, sin(animation_clock * 1.3) * 0.008, delta * 4.0)
	$Visual/RightLeg.rotation.z = lerp($Visual/RightLeg.rotation.z, -sin(animation_clock * 1.3) * 0.008, delta * 4.0)

func set_move_input(value: Vector2) -> void:
	move_input = value
