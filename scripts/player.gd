extends CharacterBody3D

@export var move_speed: float = 5.2
@export var acceleration: float = 18.0
@export var gravity: float = 20.0
@export var turn_speed: float = 10.0

var move_input := Vector2.ZERO
var animation_clock := 0.0
var gait_phase := 0.0
var gait_blend := 0.0
var selected_class := ""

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
	var speed_ratio: float = clampf(planar_speed / move_speed, 0.0, 1.25)
	gait_blend = move_toward(gait_blend, 1.0 if moving else 0.0, delta * 4.5)
	if moving:
		gait_phase += delta * lerp(7.0, 12.5, speed_ratio)
	var swing := sin(gait_phase)
	var stride: float = 0.52 * speed_ratio * gait_blend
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
	var weapon := $Visual.get_node_or_null("ClassWeapon")
	if weapon:
		weapon.rotation.x = sin(gait_phase) * 0.10 * speed_ratio + sin(animation_clock * 1.4) * 0.025
		weapon.rotation.z = sin(gait_phase * 0.5) * 0.035 * speed_ratio


func _unhandled_input(event: InputEvent) -> void:
	if not event is InputEventKey or not event.pressed or event.echo:
		return
	match event.keycode:
		KEY_I:
			play_visual_skill(0)
		KEY_O:
			play_visual_skill(1)
		KEY_P:
			play_visual_skill(2)
		KEY_K:
			play_visual_skill(3)


func play_visual_skill(slot: int) -> void:
	if selected_class.is_empty():
		return
	var palette: Array[Color]
	if selected_class == "paladin":
		palette = [Color(1.0, 0.78, 0.28), Color(1.0, 0.91, 0.62), Color(0.48, 0.78, 1.0), Color(0.42, 1.0, 0.65)]
	else:
		palette = [Color(0.38, 0.78, 1.0), Color(1.0, 0.38, 0.18), Color(0.48, 0.62, 1.0), Color(0.72, 0.48, 1.0)]
	var tint: Color = palette[clampi(slot, 0, 3)]
	var effect := Node3D.new()
	effect.name = "SkillVisualPreview"
	get_tree().current_scene.add_child(effect)
	effect.global_position = global_position + Vector3.UP * 0.12
	var ring := MeshInstance3D.new()
	var ring_mesh := TorusMesh.new()
	ring_mesh.inner_radius = 0.55
	ring_mesh.outer_radius = 0.64
	ring.mesh = ring_mesh
	ring.rotation.x = PI * 0.5
	var ring_material := StandardMaterial3D.new()
	ring_material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	ring_material.albedo_color = tint
	ring_material.emission_enabled = true
	ring_material.emission = tint
	ring_material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	ring_material.albedo_color.a = 0.9
	ring.material_override = ring_material
	effect.add_child(ring)
	var core := MeshInstance3D.new()
	var core_mesh := SphereMesh.new()
	core_mesh.radius = 0.20 if selected_class == "paladin" else 0.16
	core_mesh.height = 0.40 if selected_class == "paladin" else 0.32
	core.mesh = core_mesh
	core.position = Vector3(0, 1.15, -0.55)
	var core_material := StandardMaterial3D.new()
	core_material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	core_material.albedo_color = tint
	core_material.emission_enabled = true
	core_material.emission = tint
	core_material.emission_energy_multiplier = 2.0
	core.material_override = core_material
	effect.add_child(core)
	if selected_class == "mage":
		for index in range(3):
			var mote := MeshInstance3D.new()
			var mote_mesh := SphereMesh.new()
			mote_mesh.radius = 0.055
			mote_mesh.height = 0.11
			mote.mesh = mote_mesh
			mote.position = Vector3(cos(index * TAU / 3.0) * 0.48, 0.9 + sin(index * TAU / 3.0) * 0.28, -0.45)
			mote.material_override = core_material
			effect.add_child(mote)
	var tween := create_tween()
	tween.set_parallel(true)
	tween.tween_property(ring, "scale", Vector3.ONE * (1.7 + slot * 0.12), 0.62).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	tween.tween_property(ring_material, "albedo_color:a", 0.0, 0.62)
	tween.tween_property(core, "position:y", 2.05 + slot * 0.08, 0.72).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	tween.tween_property(core, "scale", Vector3.ONE * 0.18, 0.72)
	tween.chain().tween_callback(effect.queue_free)



func set_move_input(value: Vector2) -> void:
	move_input = value


func apply_class_visual(class_id: String) -> void:
	selected_class = class_id
	var visual := $Visual
	var old_gear := visual.get_node_or_null("ClassGear")
	if old_gear:
		old_gear.queue_free()
	var gear := Node3D.new()
	gear.name = "ClassGear"
	visual.add_child(gear)

	var cloth := StandardMaterial3D.new()
	cloth.roughness = 0.86
	var metal := StandardMaterial3D.new()
	metal.metallic = 0.62
	metal.roughness = 0.38
	var glow := StandardMaterial3D.new()
	glow.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	glow.emission_enabled = true
	glow.emission_energy_multiplier = 1.15

	if class_id == "paladin":
		cloth.albedo_color = Color(0.18, 0.28, 0.34)
		metal.albedo_color = Color(0.72, 0.68, 0.52)
		glow.albedo_color = Color(0.95, 0.78, 0.35)
		glow.emission = Color(0.95, 0.62, 0.18)
		$Visual/Cape.material_override = cloth
		$Visual/LeftShoulder.material_override = metal
		$Visual/RightShoulder.material_override = metal
		var chest := MeshInstance3D.new()
		chest.name = "PaladinBreastplate"
		var chest_mesh := SphereMesh.new()
		chest_mesh.radius = 0.39
		chest_mesh.height = 0.72
		chest.mesh = chest_mesh
		chest.scale = Vector3(1.0, 1.0, 0.48)
		chest.position = Vector3(0, 0.98, -0.19)
		chest.material_override = metal
		gear.add_child(chest)
		var emblem := MeshInstance3D.new()
		emblem.name = "SunEmblem"
		var emblem_mesh := SphereMesh.new()
		emblem_mesh.radius = 0.105
		emblem_mesh.height = 0.08
		emblem.mesh = emblem_mesh
		emblem.position = Vector3(0, 1.05, -0.405)
		emblem.material_override = glow
		gear.add_child(emblem)
		var shield := MeshInstance3D.new()
		shield.name = "ClassShield"
		var shield_mesh := BoxMesh.new()
		shield_mesh.size = Vector3(0.48, 0.62, 0.12)
		shield.mesh = shield_mesh
		shield.position = Vector3(-0.62, 0.92, -0.12)
		shield.rotation = Vector3(0.08, 0.0, 0.12)
		shield.material_override = metal
		gear.add_child(shield)
		var shield_core := MeshInstance3D.new()
		var core_mesh := SphereMesh.new()
		core_mesh.radius = 0.12
		core_mesh.height = 0.08
		shield_core.mesh = core_mesh
		shield_core.position = Vector3(-0.62, 0.93, -0.19)
		shield_core.material_override = glow
		gear.add_child(shield_core)
		var sword := MeshInstance3D.new()
		sword.name = "ClassWeapon"
		var blade := BoxMesh.new()
		blade.size = Vector3(0.10, 0.78, 0.045)
		sword.mesh = blade
		sword.position = Vector3(0.61, 1.0, -0.12)
		sword.rotation.z = -0.18
		sword.material_override = metal
		gear.add_child(sword)
		var hilt := MeshInstance3D.new()
		var hilt_mesh := BoxMesh.new()
		hilt_mesh.size = Vector3(0.28, 0.09, 0.09)
		hilt.mesh = hilt_mesh
		hilt.position = Vector3(0.61, 0.62, -0.12)
		hilt.material_override = glow
		gear.add_child(hilt)
	else:
		cloth.albedo_color = Color(0.22, 0.19, 0.39)
		metal.albedo_color = Color(0.35, 0.52, 0.72)
		glow.albedo_color = Color(0.42, 0.78, 1.0)
		glow.emission = Color(0.18, 0.55, 1.0)
		$Visual/Cape.material_override = cloth
		$Visual/LeftShoulder.material_override = metal
		$Visual/RightShoulder.material_override = metal
		var mantle := MeshInstance3D.new()
		mantle.name = "ArcaneMantle"
		var mantle_mesh := SphereMesh.new()
		mantle_mesh.radius = 0.39
		mantle_mesh.height = 0.48
		mantle.mesh = mantle_mesh
		mantle.scale = Vector3(1.0, 0.72, 0.56)
		mantle.position = Vector3(0, 1.38, 0.02)
		mantle.material_override = cloth
		gear.add_child(mantle)
		var staff := Node3D.new()
		staff.name = "ClassWeapon"
		staff.position = Vector3(0.62, 0.94, 0.02)
		gear.add_child(staff)
		var shaft := MeshInstance3D.new()
		var shaft_mesh := CylinderMesh.new()
		shaft_mesh.top_radius = 0.035
		shaft_mesh.bottom_radius = 0.055
		shaft_mesh.height = 1.55
		shaft.mesh = shaft_mesh
		shaft.material_override = cloth
		staff.add_child(shaft)
		var crystal := MeshInstance3D.new()
		var crystal_mesh := SphereMesh.new()
		crystal_mesh.radius = 0.15
		crystal_mesh.height = 0.32
		crystal.mesh = crystal_mesh
		crystal.position.y = 0.82
		crystal.material_override = glow
		staff.add_child(crystal)
		var ring := MeshInstance3D.new()
		var ring_mesh := TorusMesh.new()
		ring_mesh.inner_radius = 0.13
		ring_mesh.outer_radius = 0.18
		ring.mesh = ring_mesh
		ring.position.y = 0.82
		ring.rotation.x = PI * 0.5
		ring.material_override = metal
		staff.add_child(ring)
