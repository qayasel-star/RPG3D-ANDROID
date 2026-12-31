extends Node3D

const PLAYER_SCENE := preload("res://scenes/player.tscn")
const JOYSTICK_SCRIPT := preload("res://scripts/virtual_joystick.gd")
const TERRAIN_SHADER := preload("res://shaders/terrain.gdshader")
const WATER_SHADER := preload("res://shaders/water.gdshader")
const FOLIAGE_SHADER := preload("res://shaders/foliage.gdshader")

var player: CharacterBody3D
var world_root: Node3D
var cloud_nodes: Array[Node3D] = []
var firefly_nodes: Array[Node3D] = []
var butterfly_nodes: Array[Node3D] = []
var wildlife_nodes: Array[Node3D] = []
var rabbit_nodes: Array[Node3D] = []
var bird_nodes: Array[Node3D] = []
var farm_birds: Array[Node3D] = []
var monster_nodes: Array[Node3D] = []
var ambient_motes: Array[Node3D] = []
var falling_leaves: Array[Node3D] = []
var flower_nodes: Array[Node3D] = []
var reed_nodes: Array[Node3D] = []
var fish_nodes: Array[Node3D] = []
var turtle_nodes: Array[Node3D] = []
var dragonfly_nodes: Array[Node3D] = []
var water_skater_nodes: Array[Node3D] = []
var frog_nodes: Array[Node3D] = []
var tadpole_nodes: Array[Node3D] = []
var lily_nodes: Array[Node3D] = []
var resource_visual_nodes: Array[Node3D] = []
var village_npcs: Array[Node3D] = []
var ambient_clock := 0.0
var ambient_update_accumulator := 0.0
var journal_panel: Control
var inventory_panel: Control
var interaction_button: Button
var interaction_hint: Label
var interaction_target: Node3D
var collected_resources: Dictionary = {}
var npc_talk_count: Dictionary = {}

func _ready() -> void:
	randomize()
	_build_environment()
	world_root = Node3D.new()
	world_root.name = "World"
	add_child(world_root)
	_build_terrain()
	_build_path()
	_build_pond()
	_build_pond_life()
	_build_forest()
	_build_flora_details()
	_build_resource_visuals()
	_build_sky_details()
	_build_butterflies()
	_build_landmarks()
	_build_biome_regions()
	_build_greenhollow_hamlet()
	_build_wildlife()
	_build_rabbits()
	_build_birds()
	_build_farm_birds()
	_build_monster_roster()
	_build_medium_creature_family()
	_build_first_creature_family()
	_build_ambient_particles()
	_spawn_player()
	_build_hud()
	_build_class_selection()
	call_deferred("_audit_mesh_instances")

func _audit_mesh_instances() -> void:
	var pending: Array[Node] = [get_tree().root]
	var missing_meshes := 0
	while not pending.is_empty():
		var current: Node = pending.pop_back()
		if current is MeshInstance3D and (current as MeshInstance3D).mesh == null:
			missing_meshes += 1
			push_warning("MeshInstance3D without mesh: %s" % current.get_path())
		for child in current.get_children():
			pending.append(child)
	print("MESH_AUDIT missing=%d" % missing_meshes)

func _build_environment() -> void:
	var world_env := WorldEnvironment.new()
	var env := Environment.new()
	env.background_mode = Environment.BG_SKY
	var sky := Sky.new()
	var sky_mat := ProceduralSkyMaterial.new()
	sky_mat.sky_top_color = Color(0.20, 0.39, 0.58)
	sky_mat.sky_horizon_color = Color(0.72, 0.82, 0.86)
	sky_mat.ground_bottom_color = Color(0.15, 0.20, 0.18)
	sky_mat.ground_horizon_color = Color(0.52, 0.60, 0.54)
	sky_mat.sun_angle_max = 18.0
	sky.sky_material = sky_mat
	env.sky = sky
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color(0.67, 0.75, 0.82)
	env.ambient_light_energy = 0.72
	env.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	env.tonemap_exposure = 1.08
	env.fog_enabled = true
	env.fog_light_color = Color(0.66, 0.76, 0.78)
	env.fog_density = 0.006
	env.reflected_light_source = Environment.REFLECTION_SOURCE_BG
	world_env.environment = env
	add_child(world_env)

	var sun := DirectionalLight3D.new()
	sun.name = "WarmSun"
	sun.rotation_degrees = Vector3(-48, -32, 0)
	sun.light_color = Color(1.0, 0.91, 0.76)
	sun.light_energy = 1.25
	sun.shadow_enabled = true
	sun.directional_shadow_max_distance = 55.0
	sun.shadow_bias = 0.04
	add_child(sun)

	var fill := OmniLight3D.new()
	fill.position = Vector3(0, 5, 0)
	fill.omni_range = 18.0
	fill.light_color = Color(0.48, 0.66, 0.82)
	fill.light_energy = 0.22
	add_child(fill)

func _terrain_height(x: float, z: float) -> float:
	var hills := sin(x * 0.19) * 0.42 + cos(z * 0.16) * 0.34
	var waves := sin((x + z) * 0.11) * 0.18
	var clearing := exp(-((x * x) + (z * z)) / 105.0)
	return hills + waves - clearing * 0.12

func _build_terrain() -> void:
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	var cells := 48
	var span := 48.0
	for z in range(cells):
		for x in range(cells):
			var x0 := -span * 0.5 + span * float(x) / cells
			var x1 := -span * 0.5 + span * float(x + 1) / cells
			var z0 := -span * 0.5 + span * float(z) / cells
			var z1 := -span * 0.5 + span * float(z + 1) / cells
			var a := Vector3(x0, _terrain_height(x0, z0), z0)
			var b := Vector3(x1, _terrain_height(x1, z0), z0)
			var c := Vector3(x0, _terrain_height(x0, z1), z1)
			var d := Vector3(x1, _terrain_height(x1, z1), z1)
			st.add_vertex(a); st.add_vertex(c); st.add_vertex(b)
			st.add_vertex(b); st.add_vertex(c); st.add_vertex(d)
	st.generate_normals()
	var mesh := st.commit()
	var ground := MeshInstance3D.new()
	ground.name = "RollingMeadow"
	ground.mesh = mesh
	var mat := ShaderMaterial.new()
	mat.shader = TERRAIN_SHADER
	ground.material_override = mat
	world_root.add_child(ground)

	var collider := StaticBody3D.new()
	collider.name = "TerrainCollision"
	var shape := ConcavePolygonShape3D.new()
	shape.set_faces(mesh.get_faces())
	var collision := CollisionShape3D.new()
	collision.shape = shape
	collider.add_child(collision)
	world_root.add_child(collider)

	# A broad, softly colored clearing under the starting point.
	_add_disc(Vector3(0, _terrain_height(0, 0) + 0.025, 0), 5.4, Color(0.38, 0.49, 0.28), 48)

func _build_path() -> void:
	var points := [Vector3(0, 0, 5.0), Vector3(1.0, 0, 8.0), Vector3(3.2, 0, 11.0), Vector3(6.2, 0, 13.0), Vector3(9.5, 0, 14.0)]
	for i in range(points.size() - 1):
		var p1: Vector3 = points[i]
		var p2: Vector3 = points[i + 1]
		var mid := (p1 + p2) * 0.5
		mid.y = _terrain_height(mid.x, mid.z) + 0.035
		var length := Vector2(p2.x - p1.x, p2.z - p1.z).length()
		var strip := MeshInstance3D.new()
		var box := BoxMesh.new()
		box.size = Vector3(2.2, 0.07, length + 0.25)
		strip.mesh = box
		strip.position = mid
		strip.rotation.y = atan2(p2.x - p1.x, p2.z - p1.z)
		var path_mat := StandardMaterial3D.new()
		path_mat.albedo_color = Color(0.55, 0.43, 0.29)
		path_mat.roughness = 1.0
		strip.material_override = path_mat
		world_root.add_child(strip)

func _build_pond() -> void:
	var center := Vector3(10.0, _terrain_height(10, 5) - 0.02, 5.0)
	_add_disc(center + Vector3(0, 0.03, 0), 4.1, Color(0.32, 0.38, 0.25), 48, Vector2(1.25, 0.78))
	var water := MeshInstance3D.new()
	var sphere := SphereMesh.new()
	sphere.radius = 1.0
	sphere.height = 0.24
	sphere.radial_segments = 32
	sphere.rings = 8
	water.mesh = sphere
	water.position = center + Vector3(0, 0.14, 0)
	water.scale = Vector3(4.5, 0.16, 2.9)
	var water_mat := ShaderMaterial.new()
	water_mat.shader = WATER_SHADER
	water.material_override = water_mat
	world_root.add_child(water)
	for i in range(3):
		var reed := _make_reed()
		var angle := float(i) * 2.1
		reed.position = center + Vector3(cos(angle) * 3.4, 0.0, sin(angle) * 2.0)
		world_root.add_child(reed)
		reed_nodes.append(reed)
	for i in range(4):
		var stone := _make_rock(0.55 + float(i % 2) * 0.2)
		var angle := float(i) * 1.55
		stone.position = center + Vector3(cos(angle) * 4.6, 0.1, sin(angle) * 3.0)
		world_root.add_child(stone)

func _build_forest() -> void:
	for i in range(34):
		var angle := float(i) * 2.399
		var distance := 10.0 + float(i % 5) * 2.3
		var x := cos(angle) * distance
		var z := sin(angle) * distance
		if Vector2(x, z).distance_to(Vector2(10, 5)) < 6.0:
			continue
		if Vector2(x, z).length() < 7.0 or Vector2(x + 13.0, z + 2.5).length() < 7.2:
			continue
		_add_tree(Vector3(x, _terrain_height(x, z), z), 0.82 + float(i % 4) * 0.12)
	for i in range(62):
		var x := randf_range(-21.0, 21.0)
		var z := randf_range(-21.0, 21.0)
		if Vector2(x, z).length() < 5.8 or Vector2(x - 10, z - 5).length() < 5.2 or Vector2(x + 13.0, z + 2.5).length() < 7.2:
			continue
		if randf() < 0.58:
			var grass := _make_grass()
			grass.position = Vector3(x, _terrain_height(x, z), z)
			grass.rotation.y = randf_range(0.0, TAU)
			world_root.add_child(grass)
		else:
			var flower := _make_flower()
			flower.position = Vector3(x, _terrain_height(x, z), z)
			world_root.add_child(flower)
			flower_nodes.append(flower)
	for i in range(16):
		var x := randf_range(-20.0, 20.0)
		var z := randf_range(-20.0, 20.0)
		if Vector2(x, z).length() > 6.5:
			var rock := _make_rock(randf_range(0.45, 0.9))
			rock.position = Vector3(x, _terrain_height(x, z), z)
			world_root.add_child(rock)
	# Dense low shrubs and fern-like bushes break up repeated ground silhouettes.
	for i in range(26):
		var x := randf_range(-21.0, 21.0)
		var z := randf_range(-21.0, 21.0)
		if Vector2(x, z).length() < 6.0 or Vector2(x - 10.0, z - 5.0).length() < 5.4 or Vector2(x + 13.0, z + 2.5).length() < 7.2:
			continue
		var shrub := _make_shrub_variant(i)
		shrub.position = Vector3(x, _terrain_height(x, z), z)
		shrub.rotation.y = randf_range(0.0, TAU)
		shrub.scale = Vector3.ONE * randf_range(0.72, 1.18)
		world_root.add_child(shrub)

func _process(delta: float) -> void:
	# Ambient life is intentionally updated at 30 Hz; the player remains full-rate.
	# Accumulating elapsed time keeps movement speed independent of frame rate.
	ambient_update_accumulator += delta
	if ambient_update_accumulator < (1.0 / 30.0):
		return
	delta = minf(ambient_update_accumulator, 0.1)
	ambient_update_accumulator = 0.0
	ambient_clock += delta
	_update_interaction_target()
	for i in range(cloud_nodes.size()):
		var cloud := cloud_nodes[i]
		cloud.position.x += delta * (0.16 + float(i % 3) * 0.045)
		if cloud.position.x > 34.0:
			cloud.position.x = -34.0
	for i in range(firefly_nodes.size()):
		var glow := firefly_nodes[i]
		var phase := ambient_clock * 1.7 + float(i) * 1.91
		var home: Vector3 = glow.get_meta("home_position")
		glow.position = home + Vector3(sin(phase * 0.43) * 0.12, sin(phase) * 0.28, cos(phase * 0.37) * 0.10)
	for i in range(butterfly_nodes.size()):
		var butterfly := butterfly_nodes[i]
		var phase := ambient_clock * 1.25 + float(i) * 2.4
		var home: Vector3 = butterfly.get_meta("home_position")
		butterfly.position = home + Vector3(cos(phase) * 0.48, sin(phase * 1.8) * 0.22, sin(phase * 0.72) * 0.40)
		butterfly.rotation.y = atan2(cos(phase), sin(phase * 0.72))
		var wing_flap := sin(ambient_clock * 15.0 + float(i)) * 0.75
		butterfly.get_node("LeftWing").rotation.y = wing_flap
		butterfly.get_node("RightWing").rotation.y = -wing_flap

	for i in range(village_npcs.size()):
		var villager := village_npcs[i]
		var phase := ambient_clock * 0.72 + float(i) * 1.31
		villager.rotation.y = sin(phase * 0.48) * 0.045
		var left_arm := villager.get_node_or_null("LeftArm")
		var right_arm := villager.get_node_or_null("RightArm")
		var npc_id := str(villager.get_meta("npc_id", ""))
		if left_arm:
			left_arm.rotation.x = sin(phase) * 0.035
		if right_arm:
			right_arm.rotation.x = -sin(phase * 0.91) * 0.035
		# Distinct idle gestures communicate each villager's occupation.
		match npc_id:
			"npc_maela", "npc_oren":
				if left_arm:
					left_arm.rotation.x = sin(phase * 0.72) * 0.10
				if right_arm:
					right_arm.rotation.x = -0.08 + sin(phase * 0.72 + 1.2) * 0.07
			"npc_taren":
				if right_arm:
					right_arm.rotation.x = -0.22 + sin(phase * 0.55) * 0.10
			"npc_iria":
				if left_arm:
					left_arm.rotation.x = -0.18 + sin(phase * 1.35) * 0.12
			"npc_eldo", "npc_borin":
				if left_arm:
					left_arm.rotation.x = sin(phase * 1.8) * 0.16
				if right_arm:
					right_arm.rotation.x = -sin(phase * 1.8) * 0.16
			"npc_sella":
				if right_arm:
					right_arm.rotation.x = -0.12 + sin(phase * 0.9) * 0.15
			"npc_nima":
				villager.rotation.y += sin(phase * 0.42) * 0.025
		var head := villager.get_node_or_null("Head")
		if head:
			head.rotation.y = sin(phase * 0.37) * 0.07
			if npc_id == "npc_iria" or npc_id == "npc_borin":
				head.rotation.x = -0.06 + sin(phase * 1.1) * 0.06
			elif npc_id == "npc_taren":
				head.rotation.x = sin(phase * 0.48) * 0.045

	for i in range(wildlife_nodes.size()):
		var animal := wildlife_nodes[i]
		var phase := ambient_clock * 1.35 + float(i) * 2.15
		var gait := sin(phase) * 0.22
		animal.position.x = animal.get_meta("home_x") + sin(phase * 0.32) * 0.55
		animal.position.z = animal.get_meta("home_z") + cos(phase * 0.27) * 0.48
		animal.position.y = _terrain_height(animal.position.x, animal.position.z)
		animal.rotation.y = sin(phase * 0.32 + float(i)) * 0.32
		animal.get_node("FrontLeftLeg").rotation.x = gait
		animal.get_node("BackRightLeg").rotation.x = gait
		animal.get_node("FrontRightLeg").rotation.x = -gait
		animal.get_node("BackLeftLeg").rotation.x = -gait
		animal.get_node("Head").rotation.x = sin(phase * 0.55) * 0.045


	for i in range(rabbit_nodes.size()):
		var rabbit := rabbit_nodes[i]
		var phase := ambient_clock * 1.9 + float(i) * 1.7
		var hop := pow(max(0.0, sin(phase)), 1.7)
		rabbit.position.x = rabbit.get_meta("home_x") + sin(phase * 0.24) * 0.34
		rabbit.position.z = rabbit.get_meta("home_z") + cos(phase * 0.29) * 0.30
		rabbit.position.y = _terrain_height(rabbit.position.x, rabbit.position.z) + hop * 0.24
		rabbit.rotation.y = sin(phase * 0.24 + float(i)) * 0.5
		rabbit.get_node("EarLeft").rotation.z = -0.18 + sin(phase * 0.8) * 0.12
		rabbit.get_node("EarRight").rotation.z = 0.18 - sin(phase * 0.8) * 0.12


	for i in range(monster_nodes.size()):
		var creature := monster_nodes[i]
		var phase := ambient_clock * float(creature.get_meta("motion_rate")) + float(i) * 1.43
		var home: Vector3 = creature.get_meta("home_position")
		creature.position.x = home.x + sin(phase * 0.38) * float(creature.get_meta("wander_x"))
		creature.position.z = home.z + cos(phase * 0.31) * float(creature.get_meta("wander_z"))
		creature.position.y = _terrain_height(creature.position.x, creature.position.z) + sin(phase * 1.7) * float(creature.get_meta("bob_height"))
		creature.rotation.y = sin(phase * 0.38 + float(i)) * 0.48
		var head := creature.get_node_or_null("Head")
		if head:
			head.rotation.x = sin(phase * 0.8) * 0.10
		var halo := creature.get_node_or_null("Halo")
		if halo:
			halo.rotation.y = phase * 0.42
			halo.rotation.z = sin(phase * 0.7) * 0.12
		var cap := creature.get_node_or_null("SporeCap")
		if cap:
			cap.rotation.z = sin(phase * 0.65) * 0.075
			cap.scale = Vector3(1.3, 0.65, 1.1) * (1.0 + sin(phase * 1.25) * 0.025)
		for leg_index in range(6):
			var insect_leg := creature.get_node_or_null("Leg%d" % leg_index)
			if insect_leg:
				var leg_phase := phase * 3.4 + float(leg_index % 3) * 1.2
				insect_leg.rotation.x = sin(leg_phase) * 0.12
		var ear_l := creature.get_node_or_null("EarLeft")
		var ear_r := creature.get_node_or_null("EarRight")
		if ear_l and ear_r:
			ear_l.rotation.z = -0.12 + sin(phase * 1.3) * 0.08
			ear_r.rotation.z = 0.12 - sin(phase * 1.15 + 0.5) * 0.08
		var eye_l := creature.get_node_or_null("EyeLeft")
		var eye_r := creature.get_node_or_null("EyeRight")
		if eye_l and eye_r:
			eye_l.scale = Vector3.ONE * (1.0 + sin(phase * 1.7) * 0.06)
			eye_r.scale = Vector3.ONE * (1.0 + sin(phase * 1.7 + 0.3) * 0.06)

	for i in range(medium_creature_nodes.size()):
		var beast := medium_creature_nodes[i]
		var phase := ambient_clock * float(beast.get_meta("motion_rate")) + float(i) * 1.9
		beast.position.x = beast.get_meta("home_x") + sin(phase * 0.32) * float(beast.get_meta("wander"))
		beast.position.z = beast.get_meta("home_z") + cos(phase * 0.27) * float(beast.get_meta("wander")) * 0.7
		beast.position.y = _terrain_height(beast.position.x, beast.position.z) + abs(sin(phase * 1.4)) * float(beast.get_meta("bounce"))
		beast.rotation.y = atan2(sin(phase * 0.32), cos(phase * 0.27))
		for leg_index in range(4):
			var leg := beast.get_node_or_null("Leg%d" % leg_index)
			if leg:
				leg.rotation.x = sin(phase * 1.8 + (PI if leg_index % 2 == 0 else 0.0)) * 0.16
		var head := beast.get_node_or_null("Head")
		if head:
			head.rotation.x = sin(phase * 0.65) * 0.07
		var tail := beast.get_node_or_null("Tail")
		if tail:
			tail.rotation.x = sin(phase * 1.7) * 0.22
			tail.rotation.y = sin(phase * 1.1) * 0.18
		var ear_left := beast.get_node_or_null("EarLeft")
		var ear_right := beast.get_node_or_null("EarRight")
		if ear_left and ear_right:
			ear_left.rotation.z = -0.16 + sin(phase * 1.4) * 0.09
			ear_right.rotation.z = 0.16 - sin(phase * 1.4) * 0.09
		var neck := beast.get_node_or_null("Neck")
		if neck:
			neck.rotation.x = -0.22 + sin(phase * 0.8) * 0.08

	for i in range(small_creature_nodes.size()):
		var critter := small_creature_nodes[i]
		var phase := ambient_clock * float(critter.get_meta("motion_rate")) + float(i) * 1.7
		critter.position.x = critter.get_meta("home_x") + sin(phase * 0.55) * float(critter.get_meta("wander"))
		critter.position.z = critter.get_meta("home_z") + cos(phase * 0.43) * float(critter.get_meta("wander")) * 0.8
		critter.position.y = _terrain_height(critter.position.x, critter.position.z) + max(0.0, sin(phase * 2.0)) * float(critter.get_meta("hop"))
		critter.rotation.y = atan2(sin(phase * 0.55), cos(phase * 0.43))
		var head := critter.get_node_or_null("Head")
		if head:
			head.rotation.x = sin(phase * 1.2) * 0.10
		var ear := critter.get_node_or_null("EarLeft")
		if ear:
			ear.rotation.z = -0.22 + sin(phase * 1.5) * 0.12
		var wing_l := critter.get_node_or_null("WingL")
		var wing_r := critter.get_node_or_null("WingR")
		if wing_l and wing_r:
			wing_l.rotation.z = sin(ambient_clock * 13.0 + float(i)) * 0.62
			wing_r.rotation.z = -sin(ambient_clock * 13.0 + float(i)) * 0.62
		for leg_index in range(6):
			var crab_leg := critter.get_node_or_null("Leg%d" % leg_index)
			if crab_leg:
				var side_phase := ambient_clock * 5.2 + float(leg_index % 3) * 1.35
				crab_leg.rotation.x = sin(side_phase) * 0.16
				crab_leg.rotation.z = (-0.65 if leg_index < 3 else 0.65) + cos(side_phase) * 0.10
		var claw_l := critter.get_node_or_null("ClawLeft")
		var claw_r := critter.get_node_or_null("ClawRight")
		if claw_l:
			claw_l.rotation.x = sin(phase * 1.8) * 0.10
		if claw_r:
			claw_r.rotation.x = -sin(phase * 1.8) * 0.13
		# Species-specific secondary motion: alert ears, a swaying bark crown,
		# and independently twitching moth feelers make the silhouettes readable.
		var ear_right := critter.get_node_or_null("EarRight")
		if ear and ear_right:
			ear.rotation.z = -0.22 + sin(phase * 1.5) * 0.12
			ear_right.rotation.z = 0.22 - sin(phase * 1.35 + 0.8) * 0.11
		var crown_shoot := critter.get_node_or_null("CrownShoot")
		if crown_shoot:
			crown_shoot.rotation.z = sin(phase * 0.9) * 0.09
			crown_shoot.rotation.x = cos(phase * 0.72) * 0.06
		var feeler_l := critter.get_node_or_null("FeelerL")
		var feeler_r := critter.get_node_or_null("FeelerR")
		if feeler_l:
			feeler_l.rotation.z = -0.35 + sin(phase * 2.1) * 0.12
		if feeler_r:
			feeler_r.rotation.z = 0.35 - sin(phase * 1.9 + 0.6) * 0.12

	for i in range(farm_birds.size()):
		var chicken := farm_birds[i]
		var phase := ambient_clock * 1.15 + float(i) * 1.9
		chicken.position.x = chicken.get_meta("home_x") + sin(phase * 0.31) * 0.24
		chicken.position.z = chicken.get_meta("home_z") + cos(phase * 0.27) * 0.20
		chicken.position.y = _terrain_height(chicken.position.x, chicken.position.z)
		chicken.rotation.y = sin(phase * 0.31 + float(i)) * 0.38
		var head := chicken.get_node_or_null("Head")
		if head:
			head.rotation.x = max(0.0, sin(phase * 1.7)) * 0.48
		var wing := chicken.get_node_or_null("Wing")
		if wing:
			wing.rotation.z = sin(phase * 2.1) * 0.10

	for i in range(bird_nodes.size()):
		var bird := bird_nodes[i]
		var phase := ambient_clock * 0.55 + float(i) * 0.82
		bird.position.x = bird.get_meta("origin_x") + sin(phase) * 8.0
		bird.position.z = bird.get_meta("origin_z") + cos(phase * 0.8) * 6.0
		bird.position.y = bird.get_meta("origin_y") + sin(phase * 1.4) * 0.65
		bird.rotation.y = atan2(cos(phase), -sin(phase * 0.8))
		var flap := sin(ambient_clock * 8.0 + float(i)) * 0.48
		bird.get_node("WingLeft").rotation.z = flap
		bird.get_node("WingRight").rotation.z = -flap


	for i in range(fish_nodes.size()):
		var fish := fish_nodes[i]
		var phase := ambient_clock * float(fish.get_meta("swim_rate")) + float(i) * 1.37
		var radius_x := float(fish.get_meta("radius_x"))
		var radius_z := float(fish.get_meta("radius_z"))
		fish.position.x = fish.get_meta("center_x") + cos(phase) * radius_x
		fish.position.z = fish.get_meta("center_z") + sin(phase) * radius_z
		fish.position.y = fish.get_meta("water_y") + sin(phase * 2.1) * 0.045
		fish.rotation.y = -phase + PI * 0.5
		var tail := fish.get_node_or_null("Tail")
		if tail:
			tail.rotation.y = sin(phase * 5.5) * 0.42
		var fin := fish.get_node_or_null("DorsalFin")
		if fin:
			fin.rotation.z = sin(phase * 2.0) * 0.06

	for i in range(turtle_nodes.size()):
		var turtle := turtle_nodes[i]
		var phase := ambient_clock * float(turtle.get_meta("motion_rate")) + float(i) * 2.2
		turtle.position.x = turtle.get_meta("home_x") + sin(phase * 0.34) * 0.16
		turtle.position.z = turtle.get_meta("home_z") + cos(phase * 0.29) * 0.12
		turtle.position.y = _terrain_height(turtle.position.x, turtle.position.z) + 0.035 + max(0.0, sin(phase * 0.7)) * 0.018
		turtle.rotation.y = float(turtle.get_meta("heading")) + sin(phase * 0.34) * 0.12
		for leg_index in range(4):
			var flipper := turtle.get_node_or_null("Flipper%d" % leg_index)
			if flipper:
				flipper.rotation.z = sin(phase * 2.1 + float(leg_index) * PI * 0.5) * 0.16

	for i in range(dragonfly_nodes.size()):
		var insect := dragonfly_nodes[i]
		var phase := ambient_clock * float(insect.get_meta("motion_rate")) + float(i) * 2.1
		var home: Vector3 = insect.get_meta("home_position")
		insect.position = home + Vector3(sin(phase * 0.72) * 0.72, sin(phase * 1.8) * 0.16, cos(phase * 0.58) * 0.48)
		insect.rotation.y = atan2(cos(phase * 0.58), sin(phase * 0.72))
		var flap := sin(ambient_clock * 23.0 + float(i) * 1.4) * 0.78
		var left_wing := insect.get_node_or_null("WingLeft")
		var right_wing := insect.get_node_or_null("WingRight")
		if left_wing and right_wing:
			left_wing.rotation.z = flap
			right_wing.rotation.z = -flap
		var abdomen := insect.get_node_or_null("Abdomen")
		if abdomen:
			abdomen.rotation.x = sin(phase * 1.7) * 0.08

	for i in range(water_skater_nodes.size()):
		var skater := water_skater_nodes[i]
		var phase := ambient_clock * float(skater.get_meta("motion_rate")) + float(i) * 1.8
		var home: Vector3 = skater.get_meta("home_position")
		skater.position.x = home.x + sin(phase) * 0.34
		skater.position.z = home.z + cos(phase * 0.83) * 0.28
		skater.position.y = float(skater.get_meta("water_y")) + 0.025 + sin(phase * 2.0) * 0.012
		skater.rotation.y = atan2(sin(phase), cos(phase * 0.83))
		for leg_index in range(6):
			var leg := skater.get_node_or_null("Leg%d" % leg_index)
			if leg:
				leg.rotation.z = sin(phase * 3.2 + float(leg_index) * 1.05) * 0.13

	for i in range(frog_nodes.size()):
		var frog := frog_nodes[i]
		var phase := ambient_clock * float(frog.get_meta("motion_rate")) + float(i) * 2.4
		var home: Vector3 = frog.get_meta("home_position")
		var crouch: float = maxf(0.0, sin(phase * 1.35))
		frog.position = home + Vector3(sin(phase * 0.28) * 0.20, crouch * 0.035, cos(phase * 0.24) * 0.16)
		frog.rotation.y = float(frog.get_meta("heading")) + sin(phase * 0.28) * 0.18
		var head: Node3D = frog.get_node_or_null("Head")
		if head:
			head.rotation.x = sin(phase * 1.7) * 0.08
		for leg_index in range(4):
			var leg := frog.get_node_or_null("Leg%d" % leg_index)
			if leg:
				leg.rotation.x = sin(phase * 1.35 + float(leg_index) * PI * 0.5) * 0.12

	for i in range(tadpole_nodes.size()):
		var tadpole := tadpole_nodes[i]
		var phase := ambient_clock * float(tadpole.get_meta("swim_rate")) + float(i) * 1.6
		var home: Vector3 = tadpole.get_meta("home_position")
		tadpole.position = home + Vector3(cos(phase) * 0.42, sin(phase * 1.8) * 0.025, sin(phase) * 0.30)
		tadpole.rotation.y = -phase + PI * 0.5
		var tail := tadpole.get_node_or_null("Tail")
		if tail:
			tail.rotation.y = sin(phase * 5.0) * 0.55

	for i in range(lily_nodes.size()):
		var lily := lily_nodes[i]
		var phase := ambient_clock * 0.72 + float(i) * 1.4
		lily.rotation.y += delta * 0.025
		lily.rotation.z = sin(phase) * 0.025
		lily.position.y = float(lily.get_meta("water_y")) + sin(phase * 1.5) * 0.012
		var bloom := lily.get_node_or_null("Bloom")
		if bloom:
			bloom.scale = Vector3.ONE * (0.96 + sin(phase * 1.8) * 0.035)

	for i in range(ambient_motes.size()):
		var mote := ambient_motes[i]
		var phase := ambient_clock * (0.55 + float(i % 4) * 0.12) + float(i) * 1.73
		mote.position.y = mote.get_meta("base_y") + sin(phase) * 0.32
		mote.position.x += cos(phase * 0.7) * delta * 0.10
		mote.position.z += sin(phase * 0.53) * delta * 0.08
		mote.rotation.y += delta * 0.35

	for i in range(flower_nodes.size()):
		var flower := flower_nodes[i]
		var phase := ambient_clock * 1.35 + float(i) * 1.67
		flower.rotation.z = sin(phase) * 0.075
		flower.rotation.x = cos(phase * 0.83) * 0.045
		flower.scale = Vector3.ONE * (1.0 + sin(phase * 1.6) * 0.025)

	for i in range(resource_visual_nodes.size()):
		var resource_node := resource_visual_nodes[i]
		var phase := ambient_clock * 1.25 + float(i) * 1.37
		resource_node.position.y = resource_node.get_meta("ground_y") + sin(phase) * 0.035
		resource_node.rotation.y += delta * float(resource_node.get_meta("spin_speed"))
		var glow := resource_node.get_node_or_null("GlowCore")
		if glow:
			var pulse := 0.78 + (sin(phase * 1.8) + 1.0) * 0.13
			glow.scale = Vector3.ONE * pulse

	for i in range(reed_nodes.size()):
		var reed := reed_nodes[i]
		var phase := ambient_clock * 1.1 + float(i) * 1.9
		reed.rotation.z = sin(phase) * 0.085
		reed.rotation.x = cos(phase * 0.76) * 0.055

	for i in range(falling_leaves.size()):
		var leaf := falling_leaves[i]
		var phase := ambient_clock * 1.1 + float(i) * 2.2
		leaf.position.y -= delta * (0.10 + float(i % 3) * 0.035)
		leaf.position.x += sin(phase) * delta * 0.20
		leaf.position.z += cos(phase * 0.8) * delta * 0.15
		leaf.rotation.x += delta * 0.8
		leaf.rotation.z = sin(phase) * 0.45
		if leaf.position.y < _terrain_height(leaf.position.x, leaf.position.z) + 0.25:
			leaf.position = Vector3(randf_range(-18.0, 18.0), randf_range(2.5, 5.5), randf_range(-18.0, 18.0))




var small_creature_nodes: Array[Node3D] = []

func _build_first_creature_family() -> void:
	# Four anatomically distinct forest-edge creatures; ambient-only prototypes.
	var entries := [
		{"id":"leaf_sprinter","name":"Saltahoja","pos":Vector2(-7.0, 11.5),"kind":0,"color":Color(0.42,0.62,0.25)},
		{"id":"barkling","name":"Cortezudo","pos":Vector2(-19.0, 9.0),"kind":1,"color":Color(0.39,0.27,0.16)},
		{"id":"dew_moth","name":"Polilla de Rocío","pos":Vector2(6.0, 12.0),"kind":2,"color":Color(0.54,0.76,0.78)},
		{"id":"pebble_crab","name":"Cangrejo de Guijarros","pos":Vector2(16.0, 7.0),"kind":3,"color":Color(0.48,0.51,0.49)}
	]
	for i in range(entries.size()):
		var data: Dictionary = entries[i]
		var p: Vector2 = data["pos"]
		var creature := _make_small_creature(int(data["kind"]), data["color"], i)
		creature.name = str(data["id"])
		creature.position = Vector3(p.x, _terrain_height(p.x,p.y), p.y)
		creature.set_meta("creature_id", data["id"])
		creature.set_meta("display_name", data["name"])
		creature.set_meta("home_x", p.x)
		creature.set_meta("home_z", p.y)
		creature.set_meta("motion_rate", 0.75 + float(i) * 0.12)
		creature.set_meta("wander", 0.30 + float(i % 2) * 0.12)
		creature.set_meta("hop", 0.12 if int(data["kind"]) == 0 else 0.025)
		creature.set_meta("combat_ready", false)
		world_root.add_child(creature)
		small_creature_nodes.append(creature)

func _make_small_creature(kind: int, tint: Color, index: int) -> Node3D:
	var root := Node3D.new()
	var coat := _material(tint)
	var dark := _material(tint.darkened(0.48))
	var pale := _material(tint.lightened(0.32))
	if kind == 0:
		# Leaf Sprinter: oversized hindquarters and leaf-like ears.
		var body := MeshInstance3D.new()
		var mesh := SphereMesh.new()
		mesh.radius = 0.25
		mesh.height = 0.42
		body.mesh = mesh
		body.position = Vector3(0,0.27,0.06)
		body.scale = Vector3(1.0,0.9,1.3)
		body.material_override = coat
		root.add_child(body)
		for side in [-1.0,1.0]:
			var haunch := MeshInstance3D.new()
			var hm := SphereMesh.new()
			hm.radius = 0.17
			haunch.mesh = hm
			haunch.position = Vector3(side*0.18,0.20,0.27)
			haunch.material_override = coat
			root.add_child(haunch)
			var ear := MeshInstance3D.new()
			ear.name = "EarLeft" if side < 0.0 else "EarRight"
			var em := PrismMesh.new()
			em.size = Vector3(0.12,0.42,0.055)
			ear.mesh = em
			ear.position = Vector3(side*0.11,0.67,-0.16)
			ear.rotation.z = side*0.22
			ear.material_override = _material(Color(0.28,0.48,0.18))
			root.add_child(ear)
		var head := MeshInstance3D.new()
		head.name = "Head"
		var head_mesh := SphereMesh.new()
		head_mesh.radius = 0.16
		head.mesh = head_mesh
		head.position = Vector3(0,0.43,-0.22)
		head.material_override = coat
		root.add_child(head)
	elif kind == 1:
		# Barkling: squat trunk body, root feet and a crown shoot.
		var trunk := MeshInstance3D.new()
		var tm := CylinderMesh.new()
		tm.top_radius = 0.25
		tm.bottom_radius = 0.34
		tm.height = 0.72
		trunk.mesh = tm
		trunk.position.y = 0.38
		trunk.material_override = coat
		root.add_child(trunk)
		for j in range(5):
			var rootlet := MeshInstance3D.new()
			var rm := BoxMesh.new()
			rm.size = Vector3(0.14,0.30,0.16)
			rootlet.mesh = rm
			var a := TAU*float(j)/5.0
			rootlet.position = Vector3(cos(a)*0.25,0.12,sin(a)*0.25)
			rootlet.rotation.z = cos(a)*0.45
			rootlet.material_override = dark
			root.add_child(rootlet)
		var shoot := MeshInstance3D.new()
		var sm := PrismMesh.new()
		sm.size = Vector3(0.16,0.38,0.13)
		shoot.mesh = sm
		shoot.name = "CrownShoot"
		shoot.position = Vector3(0,0.87,0)
		shoot.material_override = pale
		root.add_child(shoot)
		var head := MeshInstance3D.new()
		head.name = "Head"
		var hm := SphereMesh.new()
		hm.radius = 0.13
		head.mesh = hm
		head.position = Vector3(0,0.65,-0.23)
		head.material_override = dark
		root.add_child(head)
	elif kind == 2:
		# Dew Moth: narrow body and four broad, separately animated wings.
		var body := MeshInstance3D.new()
		var bm := CapsuleMesh.new()
		bm.radius = 0.07
		bm.height = 0.48
		body.mesh = bm
		body.rotation.x = PI*0.5
		body.position.y = 0.42
		body.material_override = dark
		root.add_child(body)
		for side in [-1.0,1.0]:
			var wing := MeshInstance3D.new()
			wing.name = "WingL" if side < 0.0 else "WingR"
			var wm := SphereMesh.new()
			wm.radius = 0.22
			wm.height = 0.055
			wing.mesh = wm
			wing.position = Vector3(side*0.20,0.48,0)
			wing.scale = Vector3(1.0,1.0,1.35)
			wing.material_override = coat
			root.add_child(wing)
			var feeler := MeshInstance3D.new()
			var fm := CylinderMesh.new()
			fm.top_radius = 0.008
			fm.bottom_radius = 0.018
			fm.height = 0.23
			feeler.mesh = fm
			feeler.name = "FeelerL" if side < 0.0 else "FeelerR"
			feeler.position = Vector3(side*0.06,0.70,-0.13)
			feeler.rotation.z = side*0.35
			feeler.material_override = pale
			root.add_child(feeler)
	else:
		# Pebble Crab: low broad shell, asymmetric claws and six walking legs.
		var shell := MeshInstance3D.new()
		var sm := SphereMesh.new()
		sm.radius = 0.34
		sm.height = 0.34
		shell.mesh = sm
		shell.position.y = 0.30
		shell.scale = Vector3(1.25,0.8,1.0)
		shell.material_override = coat
		root.add_child(shell)
		for j in range(6):
			var leg := MeshInstance3D.new()
			leg.name = "Leg%d" % j
			var lm := CylinderMesh.new()
			lm.top_radius = 0.025
			lm.bottom_radius = 0.045
			lm.height = 0.25
			leg.mesh = lm
			var side := -1.0 if j < 3 else 1.0
			leg.position = Vector3(side*0.30,0.13,(float(j%3)-1.0)*0.19)
			leg.rotation.z = side*0.65
			leg.material_override = dark
			root.add_child(leg)
		for side in [-1.0,1.0]:
			var claw := MeshInstance3D.new()
			claw.name = "ClawLeft" if side < 0.0 else "ClawRight"
			var cm := SphereMesh.new()
			cm.radius = 0.14 if side < 0.0 else 0.20
			claw.mesh = cm
			claw.position = Vector3(side*0.43,0.28,-0.28)
			claw.material_override = pale
			root.add_child(claw)
	return root


func _build_ambient_particles() -> void:
	# Soft floating pollen and drifting leaves add depth without heavy particle simulation.
	var mote_mat := StandardMaterial3D.new()
	mote_mat.albedo_color = Color(0.94, 0.82, 0.48, 0.72)
	mote_mat.emission_enabled = true
	mote_mat.emission = Color(0.72, 0.55, 0.25)
	mote_mat.emission_energy_multiplier = 0.45
	mote_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	for i in range(18):
		var mote := MeshInstance3D.new()
		var mesh := SphereMesh.new()
		mesh.radius = randf_range(0.018, 0.035)
		mesh.height = mesh.radius * 2.0
		mesh.radial_segments = 6
		mesh.rings = 3
		mote.mesh = mesh
		mote.material_override = mote_mat
		mote.position = Vector3(randf_range(-19.0, 19.0), randf_range(0.5, 3.2), randf_range(-19.0, 19.0))
		mote.set_meta("base_y", mote.position.y)
		world_root.add_child(mote)
		ambient_motes.append(mote)

	var leaf_colors := [Color(0.52, 0.35, 0.16), Color(0.68, 0.48, 0.20), Color(0.37, 0.43, 0.20)]
	for i in range(9):
		var leaf := MeshInstance3D.new()
		var leaf_mesh := SphereMesh.new()
		leaf_mesh.radius = 0.12
		leaf_mesh.height = 0.035
		leaf_mesh.radial_segments = 7
		leaf_mesh.rings = 3
		leaf.mesh = leaf_mesh
		leaf.scale = Vector3(1.0, 0.35, 1.8)
		leaf.material_override = _material(leaf_colors[i % leaf_colors.size()])
		leaf.position = Vector3(randf_range(-18.0, 18.0), randf_range(2.5, 5.5), randf_range(-18.0, 18.0))
		world_root.add_child(leaf)
		falling_leaves.append(leaf)


func _build_biome_regions() -> void:
	# Subtle ground palettes establish readable micro-biomes inside the starter valley.
	_add_disc(Vector3(-15.5, _terrain_height(-15.5, 10.0) + 0.018, 10.0), 7.0, Color(0.25, 0.34, 0.23), 56, Vector2(1.0, 0.82))
	_add_disc(Vector3(17.0, _terrain_height(17.0, 14.0) + 0.022, 14.0), 6.2, Color(0.42, 0.39, 0.28), 56, Vector2(1.0, 0.85))
	_add_disc(Vector3(-17.0, _terrain_height(-17.0, -15.0) + 0.020, -15.0), 6.5, Color(0.30, 0.37, 0.27), 56, Vector2(1.0, 0.9))
	_add_disc(Vector3(15.0, _terrain_height(15.0, -16.0) + 0.018, -16.0), 6.0, Color(0.34, 0.39, 0.30), 56, Vector2(1.0, 0.88))
	# Rocky outcrops and darker conifers mark the highland edge.
	for i in range(9):
		var angle := TAU * float(i) / 9.0
		var x := 17.0 + cos(angle) * (4.2 + float(i % 2) * 0.8)
		var z := 14.0 + sin(angle) * (3.8 + float(i % 3) * 0.4)
		var boulder := _make_rock(0.72 + float(i % 3) * 0.16)
		boulder.position = Vector3(x, _terrain_height(x, z), z)
		world_root.add_child(boulder)
	# Wetland reeds and cool ground tint extend the lagoon shoreline.
	for i in range(8):
		var angle := TAU * float(i) / 8.0
		var x := 10.0 + cos(angle) * 5.2
		var z := 5.0 + sin(angle) * 3.5
		var reed := _make_reed()
		reed.position = Vector3(x, _terrain_height(x, z), z)
		reed.rotation.y = angle
		world_root.add_child(reed)
		reed_nodes.append(reed)

func _build_greenhollow_hamlet() -> void:
	# Small starter settlement: Greenhollow, built as a visual landmark beside the meadow.
	var center := Vector2(-13.0, -2.5)
	_add_disc(Vector3(center.x, _terrain_height(center.x, center.y) + 0.035, center.y), 6.4, Color(0.48, 0.40, 0.28), 48, Vector2(1.0, 0.82))
	var house_spots := [Vector2(-15.7, -3.6), Vector2(-11.0, -4.1), Vector2(-13.4, 0.2)]
	for i in range(house_spots.size()):
		_make_hamlet_house(house_spots[i], i)
	# A small well, notice board and fence make the settlement read as a lived-in place.
	var well := MeshInstance3D.new()
	var well_mesh := CylinderMesh.new()
	well_mesh.top_radius = 0.48
	well_mesh.bottom_radius = 0.55
	well_mesh.height = 0.72
	well.mesh = well_mesh
	well.position = Vector3(-13.1, _terrain_height(-13.1, -1.9) + 0.36, -1.9)
	well.material_override = _material(Color(0.42, 0.45, 0.42))
	world_root.add_child(well)
	var water := MeshInstance3D.new()
	var water_mesh := CylinderMesh.new()
	water_mesh.top_radius = 0.34
	water_mesh.bottom_radius = 0.34
	water_mesh.height = 0.035
	water.mesh = water_mesh
	water.position = well.position + Vector3(0, 0.31, 0)
	water.material_override = _material(Color(0.20, 0.48, 0.58))
	world_root.add_child(water)
	var board := MeshInstance3D.new()
	var board_mesh := BoxMesh.new()
	board_mesh.size = Vector3(0.85, 0.82, 0.10)
	board.mesh = board_mesh
	board.position = Vector3(-17.1, _terrain_height(-17.1, -1.4) + 1.0, -1.4)
	board.material_override = _material(Color(0.30, 0.19, 0.11))
	world_root.add_child(board)
	for i in range(7):
		var post := MeshInstance3D.new()
		var post_mesh := CylinderMesh.new()
		post_mesh.top_radius = 0.045
		post_mesh.bottom_radius = 0.055
		post_mesh.height = 0.85
		post.mesh = post_mesh
		var angle := TAU * float(i) / 7.0
		post.position = Vector3(center.x + cos(angle) * 6.0, _terrain_height(center.x + cos(angle) * 6.0, center.y + sin(angle) * 5.0) + 0.42, center.y + sin(angle) * 5.0)
		post.material_override = _material(Color(0.31, 0.21, 0.13))
		world_root.add_child(post)
	# Named story NPCs plus two residents; nameplates are presentation only.
	_add_hamlet_npc("Maela", "Guardiana del valle", Vector3(-14.0, 0.0, -0.2), Color(0.56, 0.34, 0.22), Color(0.78, 0.68, 0.45))
	_add_hamlet_npc("Taren", "Cartógrafo", Vector3(-11.4, 0.0, -1.2), Color(0.25, 0.39, 0.48), Color(0.72, 0.59, 0.36))
	_add_hamlet_npc("Iria", "Aprendiz de herborista", Vector3(-15.7, 0.0, 1.7), Color(0.31, 0.48, 0.30), Color(0.84, 0.69, 0.48))
	_add_hamlet_npc("Eldo", "Artesano", Vector3(-10.2, 0.0, 1.4), Color(0.47, 0.30, 0.23), Color(0.65, 0.66, 0.58))
	_add_hamlet_npc("Nima", "Vecina", Vector3(-17.0, 0.0, -3.1), Color(0.48, 0.29, 0.40), Color(0.83, 0.70, 0.53))
	_add_hamlet_npc("Borin", "Granjero", Vector3(-18.0, 0.0, 0.0), Color(0.40, 0.34, 0.24), Color(0.75, 0.62, 0.39))
	_add_hamlet_npc("Sella", "Comerciante ambulante", Vector3(-9.0, 0.0, -3.0), Color(0.38, 0.31, 0.52), Color(0.84, 0.70, 0.42))
	_add_hamlet_npc("Oren", "Aprendiz de guardia", Vector3(-12.2, 0.0, 2.8), Color(0.30, 0.39, 0.42), Color(0.72, 0.75, 0.66))
	_build_hamlet_market_stall()
	_build_hamlet_garden()
	_build_hamlet_furniture()

func _make_hamlet_house(spot: Vector2, variant: int) -> void:
	var house := Node3D.new()
	house.name = "GreenhollowHouse_%02d" % variant
	house.position = Vector3(spot.x, _terrain_height(spot.x, spot.y), spot.y)
	house.rotation.y = [0.22, -0.35, 0.68][variant]
	var wall := _material([Color(0.57, 0.43, 0.30), Color(0.48, 0.39, 0.30), Color(0.61, 0.49, 0.34)][variant])
	var roof_mat := _material([Color(0.30, 0.20, 0.16), Color(0.34, 0.24, 0.19), Color(0.27, 0.25, 0.19)][variant])
	var timber := _material(Color(0.25, 0.16, 0.10))
	var stone := _material(Color(0.34, 0.34, 0.30))
	var trim := _material(Color(0.70, 0.57, 0.39))
	var glass := _material(Color(0.88, 0.65, 0.34))
	var body := MeshInstance3D.new()
	var body_mesh := BoxMesh.new()
	body_mesh.size = Vector3(2.6, 1.8, 2.2)
	body.mesh = body_mesh
	body.position.y = 0.9
	body.material_override = wall
	house.add_child(body)
	var roof := MeshInstance3D.new()
	var roof_mesh := PrismMesh.new()
	roof_mesh.size = Vector3(3.0, 1.25, 2.6)
	roof.mesh = roof_mesh
	roof.position.y = 2.35
	roof.material_override = roof_mat
	house.add_child(roof)
	# A low stone plinth visually anchors each cottage to the terrain.
	for side in [-1.0, 1.0]:
		_add_house_detail(house, "StoneFoundation", Vector3(0.18, 0.34, 2.18), Vector3(side * 1.22, 0.20, 0.0), stone)
		_add_house_detail(house, "FrontFoundation", Vector3(2.42, 0.34, 0.16), Vector3(0.0, 0.20, -1.04), stone)
	# Exposed timber at the eaves and gable ends breaks up the broad roof silhouette.
	for side in [-1.0, 1.0]:
		_add_house_detail(house, "EaveBeam", Vector3(0.13, 0.16, 2.55), Vector3(side * 1.42, 1.93, 0.0), timber)
	_add_house_detail(house, "FrontGableBeam", Vector3(2.85, 0.12, 0.12), Vector3(0.0, 2.05, -1.17), timber)
	_add_house_detail(house, "DoorLintel", Vector3(0.72, 0.13, 0.12), Vector3(0.0, 1.20, -1.20), timber)
	_add_house_detail(house, "DoorFrameLeft", Vector3(0.11, 1.22, 0.12), Vector3(-0.30, 0.60, -1.20), trim)
	_add_house_detail(house, "DoorFrameRight", Vector3(0.11, 1.22, 0.12), Vector3(0.30, 0.60, -1.20), trim)
	var door := MeshInstance3D.new()
	var door_mesh := BoxMesh.new()
	door_mesh.size = Vector3(0.48, 1.12, 0.08)
	door.mesh = door_mesh
	door.position = Vector3(0.0, 0.56, -1.14)
	door.material_override = timber
	house.add_child(door)
	_add_house_detail(house, "DoorHandle", Vector3(0.055, 0.055, 0.035), Vector3(0.16, 0.57, -1.205), trim)
	for side in [-1.0, 1.0]:
		var window := MeshInstance3D.new()
		var window_mesh := BoxMesh.new()
		window_mesh.size = Vector3(0.38, 0.34, 0.07)
		window.mesh = window_mesh
		window.position = Vector3(side * 0.82, 1.05, -1.15)
		window.material_override = glass
		house.add_child(window)
		# Window casing and hinged shutters make the three homes less generic.
		_add_house_detail(house, "WindowTopFrame", Vector3(0.52, 0.08, 0.10), Vector3(side * 0.82, 1.27, -1.20), trim)
		_add_house_detail(house, "WindowBottomFrame", Vector3(0.52, 0.08, 0.10), Vector3(side * 0.82, 0.83, -1.20), trim)
		_add_house_detail(house, "WindowLeftFrame", Vector3(0.08, 0.48, 0.10), Vector3(side * 0.58, 1.05, -1.20), trim)
		_add_house_detail(house, "WindowRightFrame", Vector3(0.08, 0.48, 0.10), Vector3(side * 1.06, 1.05, -1.20), trim)
		for shutter_side in [-1.0, 1.0]:
			_add_house_detail(house, "WoodenShutter", Vector3(0.13, 0.40, 0.08), Vector3(side * 0.82 + shutter_side * 0.31, 1.05, -1.19), timber)
	world_root.add_child(house)

func _add_house_detail(parent: Node3D, detail_name: String, detail_size: Vector3, detail_position: Vector3, detail_material: Material) -> void:
	var detail := MeshInstance3D.new()
	detail.name = detail_name
	var mesh := BoxMesh.new()
	mesh.size = detail_size
	detail.mesh = mesh
	detail.position = detail_position
	detail.material_override = detail_material
	parent.add_child(detail)

func _add_hamlet_npc(npc_name: String, role: String, ground_pos: Vector3, coat_color: Color, trim_color: Color) -> void:
	var npc := Node3D.new()
	npc.name = "NPC_" + npc_name
	npc.position = Vector3(ground_pos.x, _terrain_height(ground_pos.x, ground_pos.z), ground_pos.z)
	var coat := _material(coat_color)
	var trim := _material(trim_color)
	var skin := _material(Color(0.78, 0.61, 0.46))
	var body := MeshInstance3D.new()
	var body_mesh := CapsuleMesh.new()
	body_mesh.radius = 0.27
	body_mesh.height = 0.92
	body.mesh = body_mesh
	body.position.y = 0.88
	body.material_override = coat
	npc.add_child(body)
	var head := MeshInstance3D.new()
	var head_mesh := SphereMesh.new()
	head_mesh.radius = 0.23
	head_mesh.height = 0.43
	head.mesh = head_mesh
	head.position.y = 1.52
	head.material_override = skin
	npc.add_child(head)
	var hair := MeshInstance3D.new()
	var hair_mesh := SphereMesh.new()
	hair_mesh.radius = 0.24
	hair_mesh.height = 0.20
	hair.mesh = hair_mesh
	hair.position = Vector3(0, 1.70, 0.015)
	hair.material_override = trim
	npc.add_child(hair)
	for side in [-1.0, 1.0]:
		var arm := MeshInstance3D.new()
		var arm_mesh := CylinderMesh.new()
		arm_mesh.top_radius = 0.075
		arm_mesh.bottom_radius = 0.09
		arm_mesh.height = 0.62
		arm.name = "LeftArm" if side < 0.0 else "RightArm"
		arm.mesh = arm_mesh
		arm.position = Vector3(side * 0.34, 0.91, 0)
		arm.rotation.z = side * -0.16
		arm.material_override = coat
		npc.add_child(arm)
	# Small role-specific props make the villagers easier to distinguish at a glance.
	if npc_name == "Maela" or npc_name == "Oren":
		var shoulder := MeshInstance3D.new()
		var shoulder_mesh := BoxMesh.new()
		shoulder_mesh.size = Vector3(0.72, 0.18, 0.38)
		shoulder.mesh = shoulder_mesh
		shoulder.position.y = 1.22
		shoulder.material_override = trim
		npc.add_child(shoulder)
	elif npc_name == "Taren":
		var pack := MeshInstance3D.new()
		var pack_mesh := BoxMesh.new()
		pack_mesh.size = Vector3(0.42, 0.52, 0.22)
		pack.mesh = pack_mesh
		pack.position = Vector3(0, 0.96, 0.27)
		pack.material_override = trim
		npc.add_child(pack)
	elif npc_name == "Iria":
		var satchel := MeshInstance3D.new()
		var satchel_mesh := SphereMesh.new()
		satchel_mesh.radius = 0.20
		satchel_mesh.height = 0.30
		satchel.mesh = satchel_mesh
		satchel.position = Vector3(0.30, 0.75, 0.12)
		satchel.material_override = trim
		npc.add_child(satchel)
	elif npc_name == "Eldo" or npc_name == "Borin":
		var apron := MeshInstance3D.new()
		var apron_mesh := BoxMesh.new()
		apron_mesh.size = Vector3(0.42, 0.52, 0.07)
		apron.mesh = apron_mesh
		apron.position = Vector3(0, 0.78, -0.25)
		apron.material_override = trim
		npc.add_child(apron)
	elif npc_name == "Sella":
		var hood := MeshInstance3D.new()
		var hood_mesh := SphereMesh.new()
		hood_mesh.radius = 0.29
		hood_mesh.height = 0.34
		hood.mesh = hood_mesh
		hood.position.y = 1.66
		hood.material_override = trim
		npc.add_child(hood)
	var nameplate := Label3D.new()
	nameplate.text = npc_name
	nameplate.position.y = 2.05
	nameplate.font_size = 30
	nameplate.pixel_size = 0.006
	nameplate.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	nameplate.modulate = trim.albedo_color
	nameplate.outline_size = 5
	nameplate.outline_modulate = Color(0.04, 0.07, 0.05, 0.95)
	npc.add_child(nameplate)
	npc.set_meta("npc_id", "npc_" + npc_name.to_lower())
	npc.set_meta("display_name", npc_name)
	npc.set_meta("role", role)
	npc.set_meta("interaction_ready", false)
	world_root.add_child(npc)
	village_npcs.append(npc)


func _build_hamlet_market_stall() -> void:
	var stall := Node3D.new()
	stall.name = "GreenhollowMarketStall"
	stall.position = Vector3(-9.0, _terrain_height(-9.0, -5.0), -5.0)
	var wood := _material(Color(0.34, 0.22, 0.13))
	var canopy := _material(Color(0.67, 0.43, 0.25))
	for x in [-0.85, 0.85]:
		for z in [-0.45, 0.45]:
			var post := MeshInstance3D.new()
			var mesh := CylinderMesh.new()
			mesh.top_radius = 0.045
			mesh.bottom_radius = 0.055
			mesh.height = 1.85
			post.mesh = mesh
			post.position = Vector3(x, 0.92, z)
			post.material_override = wood
			stall.add_child(post)
	var counter := MeshInstance3D.new()
	var counter_mesh := BoxMesh.new()
	counter_mesh.size = Vector3(1.9, 0.72, 0.72)
	counter.mesh = counter_mesh
	counter.position.y = 0.55
	counter.material_override = wood
	stall.add_child(counter)
	var awning := MeshInstance3D.new()
	var awning_mesh := BoxMesh.new()
	awning_mesh.size = Vector3(2.05, 0.12, 1.25)
	awning.mesh = awning_mesh
	awning.position.y = 1.88
	awning.material_override = canopy
	stall.add_child(awning)
	world_root.add_child(stall)

func _build_hamlet_garden() -> void:
	var garden := Node3D.new()
	garden.name = "GreenhollowHerbGarden"
	garden.position = Vector3(-18.0, _terrain_height(-18.0, 3.5), 3.5)
	for row in range(3):
		for col in range(4):
			var plant := _make_fern() if (row + col) % 3 == 0 else _make_shrub()
			plant.scale = Vector3.ONE * 0.42
			plant.position = Vector3(float(col) * 0.48 - 0.72, 0.0, float(row) * 0.55 - 0.55)
			garden.add_child(plant)
	var border := MeshInstance3D.new()
	var border_mesh := BoxMesh.new()
	border_mesh.size = Vector3(2.4, 0.12, 1.9)
	border.mesh = border_mesh
	border.position.y = 0.06
	border.material_override = _material(Color(0.30, 0.21, 0.13))
	garden.add_child(border)
	world_root.add_child(garden)

func _build_hamlet_furniture() -> void:
	# Benches, barrels and warm lanterns give the village square a lived-in silhouette.
	var wood := _material(Color(0.34, 0.23, 0.15))
	var iron := _material(Color(0.24, 0.27, 0.25))
	for p in [Vector2(-13.8, -5.2), Vector2(-10.1, 0.1)]:
		var bench := Node3D.new()
		bench.position = Vector3(p.x, _terrain_height(p.x, p.y), p.y)
		for z in [-0.18, 0.18]:
			var seat_leg := MeshInstance3D.new()
			var leg_mesh := BoxMesh.new()
			leg_mesh.size = Vector3(0.10, 0.48, 0.10)
			seat_leg.mesh = leg_mesh
			seat_leg.position = Vector3(0, 0.24, z)
			seat_leg.material_override = iron
			bench.add_child(seat_leg)
		var seat := MeshInstance3D.new()
		var seat_mesh := BoxMesh.new()
		seat_mesh.size = Vector3(1.15, 0.12, 0.48)
		seat.mesh = seat_mesh
		seat.position.y = 0.51
		seat.material_override = wood
		bench.add_child(seat)
		var back := MeshInstance3D.new()
		var back_mesh := BoxMesh.new()
		back_mesh.size = Vector3(1.15, 0.48, 0.10)
		back.mesh = back_mesh
		back.position = Vector3(0, 0.78, -0.20)
		back.material_override = wood
		bench.add_child(back)
		world_root.add_child(bench)
	for p in [Vector2(-16.6, -5.0), Vector2(-9.2, 2.5)]:
		var barrel := MeshInstance3D.new()
		var barrel_mesh := CylinderMesh.new()
		barrel_mesh.top_radius = 0.32
		barrel_mesh.bottom_radius = 0.38
		barrel_mesh.height = 0.68
		barrel.mesh = barrel_mesh
		barrel.position = Vector3(p.x, _terrain_height(p.x, p.y) + 0.34, p.y)
		barrel.material_override = wood
		world_root.add_child(barrel)
	for p in [Vector2(-16.9, -5.2), Vector2(-9.4, -1.0), Vector2(-12.0, 4.0)]:
		var lamp := Node3D.new()
		lamp.position = Vector3(p.x, _terrain_height(p.x, p.y), p.y)
		var pole := MeshInstance3D.new()
		var pole_mesh := CylinderMesh.new()
		pole_mesh.top_radius = 0.055
		pole_mesh.bottom_radius = 0.075
		pole_mesh.height = 2.15
		pole.mesh = pole_mesh
		pole.position.y = 1.07
		pole.material_override = wood
		lamp.add_child(pole)
		var lantern := MeshInstance3D.new()
		var lantern_mesh := BoxMesh.new()
		lantern_mesh.size = Vector3(0.34, 0.42, 0.34)
		lantern.mesh = lantern_mesh
		lantern.position.y = 2.20
		var glow_mat := StandardMaterial3D.new()
		glow_mat.albedo_color = Color(1.0, 0.68, 0.28)
		glow_mat.emission_enabled = true
		glow_mat.emission = Color(1.0, 0.48, 0.16)
		glow_mat.emission_energy_multiplier = 1.2
		lantern.material_override = glow_mat
		lamp.add_child(lantern)
		var light := OmniLight3D.new()
		light.position.y = 2.20
		light.light_color = Color(1.0, 0.67, 0.35)
		light.light_energy = 0.48
		light.omni_range = 4.2
		lamp.add_child(light)
		world_root.add_child(lamp)

func _build_wildlife() -> void:
	# Small stylized deer make the clearing feel inhabited; movement is ambient only.
	var deer_positions := [Vector2(-13.0, -8.0), Vector2(15.0, -12.0), Vector2(-17.0, 13.0), Vector2(18.0, 16.0)]
	for i in range(deer_positions.size()):
		var p: Vector2 = deer_positions[i]
		var deer := _make_deer(i)
		deer.position = Vector3(p.x, _terrain_height(p.x, p.y), p.y)
		deer.set_meta("home_x", p.x)
		deer.set_meta("home_z", p.y)
		wildlife_nodes.append(deer)
		world_root.add_child(deer)

func _make_deer(index: int) -> Node3D:
	var deer := Node3D.new()
	deer.name = "MeadowDeer_%02d" % index
	var coat_colors := [Color(0.48, 0.29, 0.16), Color(0.58, 0.37, 0.21), Color(0.43, 0.25, 0.15), Color(0.64, 0.43, 0.25)]
	var coat := _material(coat_colors[index % coat_colors.size()])
	var dark := _material(Color(0.22, 0.14, 0.10))
	var cream := _material(Color(0.83, 0.72, 0.54))
	var body := MeshInstance3D.new()
	var body_mesh := CapsuleMesh.new()
	body_mesh.radius = 0.28
	body_mesh.height = 1.12
	body_mesh.radial_segments = 9
	body_mesh.rings = 5
	body.mesh = body_mesh
	body.rotation.z = PI * 0.5
	body.position = Vector3(0, 0.78, 0)
	body.material_override = coat
	deer.add_child(body)
	var chest := MeshInstance3D.new()
	var chest_mesh := SphereMesh.new()
	chest_mesh.radius = 0.29
	chest_mesh.height = 0.66
	chest_mesh.radial_segments = 9
	chest_mesh.rings = 5
	chest.mesh = chest_mesh
	chest.position = Vector3(0, 0.78, -0.39)
	chest.material_override = cream
	deer.add_child(chest)
	var head := MeshInstance3D.new()
	head.name = "Head"
	var head_mesh := SphereMesh.new()
	head_mesh.radius = 0.22
	head_mesh.height = 0.42
	head_mesh.radial_segments = 9
	head_mesh.rings = 5
	head.mesh = head_mesh
	head.position = Vector3(0, 1.05, -0.66)
	head.material_override = coat
	deer.add_child(head)
	var muzzle := MeshInstance3D.new()
	var muzzle_mesh := SphereMesh.new()
	muzzle_mesh.radius = 0.12
	muzzle_mesh.height = 0.18
	muzzle.mesh = muzzle_mesh
	muzzle.position = Vector3(0, 0.98, -0.84)
	muzzle.material_override = cream
	deer.add_child(muzzle)
	for side in [-1.0, 1.0]:
		var ear := MeshInstance3D.new()
		var ear_mesh := SphereMesh.new()
		ear_mesh.radius = 0.075
		ear_mesh.height = 0.28
		ear.mesh = ear_mesh
		ear.position = Vector3(side * 0.19, 1.24, -0.61)
		ear.rotation.z = side * -0.55
		ear.material_override = dark
		deer.add_child(ear)
		var eye := MeshInstance3D.new()
		var eye_mesh := SphereMesh.new()
		eye_mesh.radius = 0.035
		eye_mesh.height = 0.05
		eye.mesh = eye_mesh
		eye.position = Vector3(side * 0.17, 1.09, -0.82)
		eye.material_override = dark
		deer.add_child(eye)
	var leg_names := ["FrontLeftLeg", "FrontRightLeg", "BackLeftLeg", "BackRightLeg"]
	for j in range(leg_names.size()):
		var leg := MeshInstance3D.new()
		leg.name = leg_names[j]
		var leg_mesh := CylinderMesh.new()
		leg_mesh.top_radius = 0.055
		leg_mesh.bottom_radius = 0.045
		leg_mesh.height = 0.56
		leg_mesh.radial_segments = 7
		leg.mesh = leg_mesh
		var side := -1.0 if j % 2 == 0 else 1.0
		var front := j < 2
		leg.position = Vector3(side * 0.17, 0.31, -0.31 if front else 0.34)
		leg.material_override = dark
		deer.add_child(leg)
	var tail := MeshInstance3D.new()
	var tail_mesh := SphereMesh.new()
	tail_mesh.radius = 0.10
	tail_mesh.height = 0.18
	tail.mesh = tail_mesh
	tail.position = Vector3(0, 0.91, 0.56)
	tail.material_override = cream
	deer.add_child(tail)
	return deer


func _build_rabbits() -> void:
	var spots := [Vector2(-8.0, 14.0), Vector2(7.0, -16.0), Vector2(-18.0, -2.0), Vector2(19.0, 7.0), Vector2(3.0, 19.0), Vector2(-10.0, -18.0)]
	for i in range(spots.size()):
		var spot: Vector2 = spots[i]
		var rabbit := _make_rabbit(i)
		rabbit.position = Vector3(spot.x, _terrain_height(spot.x, spot.y), spot.y)
		rabbit.set_meta("home_x", spot.x)
		rabbit.set_meta("home_z", spot.y)
		rabbit_nodes.append(rabbit)
		world_root.add_child(rabbit)

func _make_rabbit(index: int) -> Node3D:
	var rabbit := Node3D.new()
	rabbit.name = "MeadowRabbit_%02d" % index
	var coats := [Color(0.72, 0.64, 0.51), Color(0.48, 0.38, 0.30), Color(0.82, 0.79, 0.70)]
	var coat := _material(coats[index % coats.size()])
	var pale := _material(Color(0.91, 0.82, 0.76))
	var dark := _material(Color(0.16, 0.12, 0.10))
	var body := MeshInstance3D.new()
	var body_mesh := SphereMesh.new()
	body_mesh.radius = 0.27
	body_mesh.height = 0.48
	body_mesh.radial_segments = 9
	body_mesh.rings = 5
	body.mesh = body_mesh
	body.position = Vector3(0, 0.30, 0.08)
	body.scale = Vector3(1.0, 0.88, 1.25)
	body.material_override = coat
	rabbit.add_child(body)
	var head := MeshInstance3D.new()
	var head_mesh := SphereMesh.new()
	head_mesh.radius = 0.19
	head_mesh.height = 0.34
	head_mesh.radial_segments = 9
	head_mesh.rings = 5
	head.mesh = head_mesh
	head.position = Vector3(0, 0.43, -0.22)
	head.material_override = coat
	rabbit.add_child(head)
	for side in [-1.0, 1.0]:
		var ear := MeshInstance3D.new()
		ear.name = "EarLeft" if side < 0.0 else "EarRight"
		var ear_mesh := CapsuleMesh.new()
		ear_mesh.radius = 0.055
		ear_mesh.height = 0.38
		ear_mesh.radial_segments = 7
		ear_mesh.rings = 4
		ear.mesh = ear_mesh
		ear.position = Vector3(side * 0.10, 0.68, -0.23)
		ear.rotation.z = side * 0.18
		ear.material_override = pale
		rabbit.add_child(ear)
		var eye := MeshInstance3D.new()
		var eye_mesh := SphereMesh.new()
		eye_mesh.radius = 0.026
		eye_mesh.height = 0.04
		eye.mesh = eye_mesh
		eye.position = Vector3(side * 0.145, 0.46, -0.37)
		eye.material_override = dark
		rabbit.add_child(eye)
	var nose := MeshInstance3D.new()
	var nose_mesh := SphereMesh.new()
	nose_mesh.radius = 0.045
	nose_mesh.height = 0.055
	nose.mesh = nose_mesh
	nose.position = Vector3(0, 0.36, -0.39)
	nose.material_override = pale
	rabbit.add_child(nose)
	var tail := MeshInstance3D.new()
	var tail_mesh := SphereMesh.new()
	tail_mesh.radius = 0.10
	tail_mesh.height = 0.14
	tail.mesh = tail_mesh
	tail.position = Vector3(0, 0.30, 0.39)
	tail.material_override = pale
	rabbit.add_child(tail)
	return rabbit


func _build_farm_birds() -> void:
	# A compact flock around the village garden; simple meshes keep Android cost low.
	var spots := [Vector2(-14.2, -1.8), Vector2(-15.0, -2.6), Vector2(-13.5, -3.0), Vector2(-11.8, -1.9), Vector2(-12.7, -0.8)]
	for i in range(spots.size()):
		var p: Vector2 = spots[i]
		var chicken := Node3D.new()
		chicken.name = "GreenhollowHen_%02d" % i
		chicken.position = Vector3(p.x, _terrain_height(p.x, p.y), p.y)
		chicken.set_meta("home_x", p.x)
		chicken.set_meta("home_z", p.y)
		var feather_colors := [Color(0.91, 0.87, 0.76), Color(0.58, 0.34, 0.20), Color(0.78, 0.72, 0.61)]
		var feather := _material(feather_colors[i % feather_colors.size()])
		var red := _material(Color(0.72, 0.18, 0.12))
		var beak_mat := _material(Color(0.91, 0.63, 0.18))
		var body := MeshInstance3D.new()
		var body_mesh := SphereMesh.new()
		body_mesh.radius = 0.25
		body_mesh.height = 0.43
		body_mesh.radial_segments = 8
		body_mesh.rings = 4
		body.mesh = body_mesh
		body.scale = Vector3(1.0, 0.88, 1.2)
		body.position.y = 0.34
		body.material_override = feather
		chicken.add_child(body)
		var head := MeshInstance3D.new()
		head.name = "Head"
		var head_mesh := SphereMesh.new()
		head_mesh.radius = 0.14
		head_mesh.height = 0.25
		head_mesh.radial_segments = 8
		head_mesh.rings = 4
		head.mesh = head_mesh
		head.position = Vector3(0, 0.53, -0.23)
		head.material_override = feather
		chicken.add_child(head)
		var comb := MeshInstance3D.new()
		var comb_mesh := SphereMesh.new()
		comb_mesh.radius = 0.07
		comb_mesh.height = 0.12
		comb.mesh = comb_mesh
		comb.position = Vector3(0, 0.69, -0.23)
		comb.material_override = red
		chicken.add_child(comb)
		var beak := MeshInstance3D.new()
		var beak_mesh := PrismMesh.new()
		beak_mesh.size = Vector3(0.12, 0.09, 0.15)
		beak.mesh = beak_mesh
		beak.position = Vector3(0, 0.51, -0.37)
		beak.material_override = beak_mat
		chicken.add_child(beak)
		var wing := MeshInstance3D.new()
		wing.name = "Wing"
		var wing_mesh := SphereMesh.new()
		wing_mesh.radius = 0.15
		wing_mesh.height = 0.25
		wing.mesh = wing_mesh
		wing.scale = Vector3(0.55, 0.85, 1.1)
		wing.position = Vector3(0.19, 0.38, 0.02)
		wing.material_override = feather
		chicken.add_child(wing)
		for side in [-1.0, 1.0]:
			var leg := MeshInstance3D.new()
			var leg_mesh := CylinderMesh.new()
			leg_mesh.top_radius = 0.025
			leg_mesh.bottom_radius = 0.022
			leg_mesh.height = 0.20
			leg.mesh = leg_mesh
			leg.position = Vector3(side * 0.10, 0.10, 0.0)
			leg.material_override = beak_mat
			chicken.add_child(leg)
		farm_birds.append(chicken)
		world_root.add_child(chicken)

func _build_birds() -> void:
	# A small flock circles high above the valley to add distant movement.
	for i in range(7):
		var bird := Node3D.new()
		bird.name = "SkyBird_%02d" % i
		var ox := randf_range(-12.0, 12.0)
		var oz := randf_range(-12.0, 12.0)
		var oy := randf_range(10.0, 13.0)
		bird.position = Vector3(ox, oy, oz)
		bird.set_meta("origin_x", ox)
		bird.set_meta("origin_y", oy)
		bird.set_meta("origin_z", oz)
		var feather := _material(Color(0.20, 0.24, 0.25))
		var body := MeshInstance3D.new()
		var body_mesh := SphereMesh.new()
		body_mesh.radius = 0.10
		body_mesh.height = 0.16
		body_mesh.radial_segments = 7
		body_mesh.rings = 4
		body.mesh = body_mesh
		body.scale = Vector3(0.8, 0.65, 1.6)
		body.material_override = feather
		bird.add_child(body)
		for side in [-1.0, 1.0]:
			var wing := MeshInstance3D.new()
			wing.name = "WingLeft" if side < 0.0 else "WingRight"
			var wing_mesh := BoxMesh.new()
			wing_mesh.size = Vector3(0.48, 0.045, 0.13)
			wing.mesh = wing_mesh
			wing.position = Vector3(side * 0.24, 0.015, 0.0)
			wing.rotation.y = side * -0.08
			wing.material_override = feather
			bird.add_child(wing)
		world_root.add_child(bird)
		bird_nodes.append(bird)

func _build_flora_details() -> void:
	# Small shrubs and fern-like plants break up repeated silhouettes.
	for i in range(30):
		var x := randf_range(-21.0, 21.0)
		var z := randf_range(-21.0, 21.0)
		if Vector2(x, z).length() < 6.8 or Vector2(x - 10.0, z - 5.0).length() < 5.5:
			continue
		var plant := _make_shrub() if i % 3 != 0 else _make_fern()
		plant.position = Vector3(x, _terrain_height(x, z), z)
		plant.rotation.y = randf_range(0.0, TAU)
		plant.scale = Vector3.ONE * randf_range(0.78, 1.22)
		world_root.add_child(plant)

	# Clusters of tiny mushrooms and fallen timber add scale to the forest floor.
	for i in range(12):
		var x := randf_range(-19.0, 19.0)
		var z := randf_range(-19.0, 19.0)
		if Vector2(x, z).length() < 7.0:
			continue
		var cluster := Node3D.new()
		cluster.position = Vector3(x, _terrain_height(x, z), z)
		for j in range(3):
			var mushroom := _make_mushroom(0.65 + randf_range(0.0, 0.5))
			mushroom.position = Vector3(randf_range(-0.35, 0.35), 0.0, randf_range(-0.3, 0.3))
			cluster.add_child(mushroom)
		world_root.add_child(cluster)
	for i in range(5):
		var x := randf_range(-18.0, 18.0)
		var z := randf_range(-18.0, 18.0)
		if Vector2(x, z).length() < 8.0:
			continue
		var log := MeshInstance3D.new()
		var mesh := CylinderMesh.new()
		mesh.top_radius = 0.22
		mesh.bottom_radius = 0.25
		mesh.height = randf_range(1.8, 2.8)
		mesh.radial_segments = 7
		log.mesh = mesh
		log.rotation.z = PI * 0.5 + randf_range(-0.12, 0.12)
		log.rotation.y = randf_range(0.0, TAU)
		log.position = Vector3(x, _terrain_height(x, z) + 0.23, z)
		log.material_override = _material(Color(0.27, 0.18, 0.11))
		world_root.add_child(log)

func _make_shrub() -> Node3D:
	var shrub := Node3D.new()
	for i in range(4):
		var leaf := MeshInstance3D.new()
		var mesh := SphereMesh.new()
		mesh.radius = randf_range(0.35, 0.55)
		mesh.height = mesh.radius * 1.45
		mesh.radial_segments = 7
		mesh.rings = 4
		leaf.mesh = mesh
		leaf.position = Vector3(randf_range(-0.35, 0.35), randf_range(0.25, 0.55), randf_range(-0.3, 0.3))
		leaf.material_override = _material([Color(0.18, 0.35, 0.19), Color(0.23, 0.42, 0.22), Color(0.29, 0.43, 0.22)][i % 3])
		shrub.add_child(leaf)
	return shrub

func _make_fern() -> Node3D:
	var fern := Node3D.new()
	var stem_mat := _material(Color(0.20, 0.37, 0.18))
	for i in range(7):
		var frond := MeshInstance3D.new()
		var mesh := BoxMesh.new()
		mesh.size = Vector3(0.10, 0.62 + randf() * 0.32, 0.055)
		frond.mesh = mesh
		var angle := TAU * float(i) / 7.0
		frond.position = Vector3(cos(angle) * 0.22, mesh.size.y * 0.34, sin(angle) * 0.22)
		frond.rotation = Vector3(cos(angle) * -0.62, -angle, sin(angle) * 0.62)
		frond.material_override = stem_mat
		fern.add_child(frond)
	return fern

func _make_mushroom(size_factor: float) -> Node3D:
	var mushroom := Node3D.new()
	var stem := MeshInstance3D.new()
	var stem_mesh := CylinderMesh.new()
	stem_mesh.top_radius = 0.055 * size_factor
	stem_mesh.bottom_radius = 0.075 * size_factor
	stem_mesh.height = 0.28 * size_factor
	stem.mesh = stem_mesh
	stem.position.y = 0.14 * size_factor
	stem.material_override = _material(Color(0.78, 0.70, 0.53))
	mushroom.add_child(stem)
	var cap := MeshInstance3D.new()
	var cap_mesh := SphereMesh.new()
	cap_mesh.radius = 0.19 * size_factor
	cap_mesh.height = 0.15 * size_factor
	cap_mesh.radial_segments = 9
	cap_mesh.rings = 4
	cap.mesh = cap_mesh
	cap.position.y = 0.29 * size_factor
	cap.material_override = _material([Color(0.68, 0.28, 0.19), Color(0.78, 0.58, 0.30), Color(0.55, 0.48, 0.67)][randi() % 3])
	mushroom.add_child(cap)
	return mushroom

func _build_sky_details() -> void:
	# Soft, low-poly cloud clusters drift slowly across the sky.
	for i in range(7):
		var cloud := Node3D.new()
		cloud.position = Vector3(randf_range(-28.0, 28.0), randf_range(11.0, 16.0), randf_range(-24.0, 24.0))
		for j in range(4):
			var puff := MeshInstance3D.new()
			var mesh := SphereMesh.new()
			mesh.radius = randf_range(1.0, 1.8)
			mesh.height = mesh.radius * 0.72
			mesh.radial_segments = 9
			mesh.rings = 5
			puff.mesh = mesh
			puff.position = Vector3(float(j) * 1.25 - 1.8, randf_range(-0.25, 0.35), randf_range(-0.35, 0.35))
			var cloud_mat := StandardMaterial3D.new()
			cloud_mat.albedo_color = Color(0.88, 0.93, 0.94, 0.78)
			cloud_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
			cloud_mat.roughness = 1.0
			puff.material_override = cloud_mat
			cloud.add_child(puff)
		world_root.add_child(cloud)
		cloud_nodes.append(cloud)

	# A few warm fireflies hover around the shaded edges of the clearing.
	for i in range(9):
		var firefly := Node3D.new()
		firefly.position = Vector3(randf_range(-9.0, 9.0), 0.7, randf_range(-9.0, 9.0))
		var orb := MeshInstance3D.new()
		var orb_mesh := SphereMesh.new()
		orb_mesh.radius = 0.055
		orb_mesh.height = 0.11
		orb.mesh = orb_mesh
		var orb_mat := StandardMaterial3D.new()
		orb_mat.albedo_color = Color(0.93, 0.82, 0.42)
		orb_mat.emission_enabled = true
		orb_mat.emission = Color(0.95, 0.72, 0.25)
		orb_mat.emission_energy_multiplier = 1.8
		orb.material_override = orb_mat
		firefly.add_child(orb)
		firefly.set_meta("home_position", firefly.position)
		world_root.add_child(firefly)
		firefly_nodes.append(firefly)

func _build_butterflies() -> void:
	var wing_colors := [Color(0.88, 0.58, 0.30), Color(0.45, 0.70, 0.78), Color(0.78, 0.58, 0.75)]
	for i in range(6):
		var butterfly := Node3D.new()
		butterfly.position = Vector3(randf_range(-10.0, 10.0), randf_range(0.8, 1.8), randf_range(-10.0, 10.0))
		var body := MeshInstance3D.new()
		var body_mesh := CapsuleMesh.new()
		body_mesh.radius = 0.025
		body_mesh.height = 0.18
		body.mesh = body_mesh
		body.rotation.x = PI * 0.5
		body.material_override = _material(Color(0.16, 0.13, 0.10))
		butterfly.add_child(body)
		for side in [-1, 1]:
			var wing := MeshInstance3D.new()
			wing.name = "LeftWing" if side == -1 else "RightWing"
			var wing_mesh := SphereMesh.new()
			wing_mesh.radius = 0.13
			wing_mesh.height = 0.045
			wing_mesh.radial_segments = 8
			wing_mesh.rings = 4
			wing.mesh = wing_mesh
			wing.position.x = float(side) * 0.11
			wing.scale = Vector3(1.0, 1.0, 1.35)
			wing.material_override = _material(wing_colors[i % wing_colors.size()])
			butterfly.add_child(wing)
		butterfly.set_meta("home_position", butterfly.position)
		world_root.add_child(butterfly)
		butterfly_nodes.append(butterfly)

func _build_landmarks() -> void:
	# Small weathered stone arch: a recognizable destination on the path.
	var stone_mat := _material(Color(0.43, 0.46, 0.43))
	_add_landmark_block(Vector3(8.8, _terrain_height(8.8, 14) + 1.0, 14), Vector3(0.55, 2.0, 0.55), stone_mat)
	_add_landmark_block(Vector3(11.5, _terrain_height(11.5, 14) + 1.0, 14), Vector3(0.55, 2.0, 0.55), stone_mat)
	_add_landmark_block(Vector3(10.15, _terrain_height(10.15, 14) + 2.05, 14), Vector3(3.25, 0.55, 0.65), stone_mat)
	# Broken low walls make the arch feel like part of an older ruin.
	for i in range(4):
		var ruin := MeshInstance3D.new()
		var ruin_mesh := BoxMesh.new()
		ruin_mesh.size = Vector3(0.75, 0.42 + float(i % 2) * 0.22, 0.62)
		ruin.mesh = ruin_mesh
		var side := -1.0 if i < 2 else 1.0
		ruin.position = Vector3(7.8 + float(i % 2) * 0.55, _terrain_height(7.8, 14.8) + 0.22, 15.0 + side * 0.45)
		ruin.rotation.y = float(i) * 0.24
		ruin.material_override = stone_mat
		world_root.add_child(ruin)

	# Layered masonry, worn capstones and faint runes give the old gate a crafted history.
	var worn_stone := _material(Color(0.54, 0.56, 0.51))
	var dark_stone := _material(Color(0.29, 0.33, 0.31))
	var rune_mat := StandardMaterial3D.new()
	rune_mat.albedo_color = Color(0.25, 0.66, 0.53)
	rune_mat.emission_enabled = true
	rune_mat.emission = Color(0.12, 0.48, 0.34)
	rune_mat.emission_energy_multiplier = 0.7
	for side in [-1.0, 1.0]:
		var pillar_x := 8.8 if side < 0.0 else 11.5
		var ground_y := _terrain_height(pillar_x, 14.0)
		# Three visible stone courses on each upright.
		for course in range(3):
			_add_landmark_block(Vector3(pillar_x, ground_y + 0.48 + float(course) * 0.62, 13.68), Vector3(0.61, 0.08, 0.12), worn_stone)
		_add_landmark_block(Vector3(pillar_x, ground_y + 2.04, 14.0), Vector3(0.78, 0.16, 0.82), worn_stone)
		_add_landmark_block(Vector3(pillar_x, ground_y + 1.18, 13.66), Vector3(0.12, 0.46, 0.035), rune_mat)
	# A few displaced blocks and fragments suggest the gate once belonged to a larger sanctuary.
	for i in range(5):
		var rubble_x := 7.35 + float(i) * 1.02
		var rubble_z := 15.8 + sin(float(i) * 1.7) * 0.42
		var rubble_y := _terrain_height(rubble_x, rubble_z)
		_add_landmark_block(Vector3(rubble_x, rubble_y + 0.16, rubble_z), Vector3(0.48 + float(i % 2) * 0.18, 0.28, 0.42), dark_stone)
	# Small keystone blocks break the straight lintel into readable masonry.
	for i in range(5):
		_add_landmark_block(Vector3(9.0 + float(i) * 0.57, _terrain_height(10.15, 14.0) + 2.39, 13.62), Vector3(0.48, 0.16, 0.18), worn_stone)

	# Two small lanterns frame the passage without overwhelming the scene.
	for side in [-1.0, 1.0]:
		var post := MeshInstance3D.new()
		var post_mesh := CylinderMesh.new()
		post_mesh.top_radius = 0.07
		post_mesh.bottom_radius = 0.10
		post_mesh.height = 1.35
		post.mesh = post_mesh
		post.position = Vector3(8.0 if side < 0.0 else 12.3, _terrain_height(8.0 if side < 0.0 else 12.3, 13.0) + 0.68, 13.0)
		post.material_override = _material(Color(0.25, 0.17, 0.11))
		world_root.add_child(post)
		var lamp := MeshInstance3D.new()
		var lamp_mesh := SphereMesh.new()
		lamp_mesh.radius = 0.16
		lamp_mesh.height = 0.24
		lamp.mesh = lamp_mesh
		lamp.position = post.position + Vector3(0, 0.78, 0)
		var lamp_mat := StandardMaterial3D.new()
		lamp_mat.albedo_color = Color(0.95, 0.67, 0.28)
		lamp_mat.emission_enabled = true
		lamp_mat.emission = Color(1.0, 0.48, 0.12)
		lamp_mat.emission_energy_multiplier = 1.25
		lamp.material_override = lamp_mat
		world_root.add_child(lamp)
		var lamp_light := OmniLight3D.new()
		lamp_light.position = lamp.position
		lamp_light.omni_range = 3.0
		lamp_light.light_color = Color(1.0, 0.58, 0.28)
		lamp_light.light_energy = 0.35
		world_root.add_child(lamp_light)

	var glow := OmniLight3D.new()
	glow.position = Vector3(10.15, _terrain_height(10.15, 14) + 2.7, 14)
	glow.omni_range = 5.0
	glow.light_color = Color(0.52, 0.83, 0.72)
	glow.light_energy = 0.45
	world_root.add_child(glow)

func _add_landmark_block(pos: Vector3, size: Vector3, material: Material) -> void:
	var mesh_instance := MeshInstance3D.new()
	var mesh := BoxMesh.new()
	mesh.size = size
	mesh_instance.mesh = mesh
	mesh_instance.position = pos
	mesh_instance.material_override = material
	world_root.add_child(mesh_instance)

func _add_disc(pos: Vector3, radius: float, color: Color, segments: int, stretch := Vector2.ONE) -> void:
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	for i in range(segments):
		var a1 := TAU * float(i) / segments
		var a2 := TAU * float(i + 1) / segments
		st.add_vertex(Vector3.ZERO)
		st.add_vertex(Vector3(cos(a2) * radius * stretch.x, 0, sin(a2) * radius * stretch.y))
		st.add_vertex(Vector3(cos(a1) * radius * stretch.x, 0, sin(a1) * radius * stretch.y))
	st.generate_normals()
	var disc := MeshInstance3D.new()
	disc.mesh = st.commit()
	disc.position = pos
	var mat := _material(color)
	disc.material_override = mat
	world_root.add_child(disc)

func _add_tree(pos: Vector3, tree_scale: float) -> void:
	var tree := Node3D.new()
	tree.position = pos
	tree.scale = Vector3.ONE * tree_scale
	var species := randi() % 3
	var trunk_height: float = [2.25, 2.75, 2.05][species]
	var trunk := MeshInstance3D.new()
	var trunk_mesh := CylinderMesh.new()
	trunk_mesh.top_radius = 0.13 if species == 2 else 0.16
	trunk_mesh.bottom_radius = 0.25 if species != 1 else 0.30
	trunk_mesh.height = trunk_height
	trunk.mesh = trunk_mesh
	trunk.position.y = trunk_height * 0.5
	trunk.rotation.z = randf_range(-0.045, 0.045)
	trunk.material_override = _material([Color(0.30, 0.19, 0.12), Color(0.34, 0.22, 0.14), Color(0.25, 0.18, 0.13)][species])
	tree.add_child(trunk)
	var crown_count := 4 if species == 1 else 3
	for j in range(crown_count):
		var crown := MeshInstance3D.new()
		var crown_mesh := SphereMesh.new()
		crown_mesh.radius = (0.78 if species == 2 else 1.0) - float(j) * 0.10
		crown_mesh.height = 1.55 if species == 2 else 1.8
		crown_mesh.radial_segments = 8
		crown_mesh.rings = 5
		crown.mesh = crown_mesh
		var spread := 0.42 if species == 1 else 0.25
		var crown_y: float = trunk_height * 0.78 + float(j) * (0.34 if species == 1 else 0.46)
		crown.position = Vector3(randf_range(-spread, spread), crown_y, randf_range(-spread, spread))
		var leaf_mat := ShaderMaterial.new()
		leaf_mat.shader = FOLIAGE_SHADER
		var green: Color = [Color(0.14, 0.34, 0.19), Color(0.20, 0.39, 0.21), Color(0.12, 0.29, 0.20)][species]
		leaf_mat.set_shader_parameter("leaf_color", green.lightened(randf_range(0.0, 0.12)))
		leaf_mat.set_shader_parameter("wind_strength", 0.055 + float(j) * 0.012)
		crown.material_override = leaf_mat
		tree.add_child(crown)
	world_root.add_child(tree)

func _make_shrub_variant(index: int) -> Node3D:
	var shrub := Node3D.new()
	var colors := [Color(0.18, 0.35, 0.19), Color(0.25, 0.40, 0.20), Color(0.16, 0.30, 0.22)]
	var mat := ShaderMaterial.new()
	mat.shader = FOLIAGE_SHADER
	mat.set_shader_parameter("leaf_color", colors[index % colors.size()])
	mat.set_shader_parameter("wind_strength", 0.10)
	mat.set_shader_parameter("wind_speed", 1.25)
	for i in range(4):
		var clump := MeshInstance3D.new()
		var mesh := SphereMesh.new()
		mesh.radius = randf_range(0.30, 0.48)
		mesh.height = randf_range(0.48, 0.72)
		mesh.radial_segments = 7
		mesh.rings = 4
		clump.mesh = mesh
		clump.position = Vector3(randf_range(-0.38, 0.38), randf_range(0.28, 0.48), randf_range(-0.34, 0.34))
		clump.material_override = mat
		shrub.add_child(clump)
	return shrub

func _make_rock(size: float) -> Node3D:
	var rock := MeshInstance3D.new()
	var mesh := SphereMesh.new()
	mesh.radius = size
	mesh.height = size * 1.25
	mesh.radial_segments = 7
	mesh.rings = 4
	rock.mesh = mesh
	rock.scale = Vector3(1.25, 0.72, 0.92)
	rock.material_override = _material(Color(0.36, 0.39, 0.38))
	return rock

func _make_grass() -> Node3D:
	var tuft := Node3D.new()
	var mat := ShaderMaterial.new()
	mat.shader = FOLIAGE_SHADER
	mat.set_shader_parameter("leaf_color", Color(0.36, 0.53, 0.27, 1.0))
	mat.set_shader_parameter("wind_strength", 0.16)
	mat.set_shader_parameter("wind_speed", 1.8)
	for i in range(3):
		var blade := MeshInstance3D.new()
		var mesh := BoxMesh.new()
		mesh.size = Vector3(0.055, randf_range(0.25, 0.48), 0.07)
		blade.mesh = mesh
		blade.position = Vector3(randf_range(-0.12, 0.12), mesh.size.y * 0.5, randf_range(-0.1, 0.1))
		blade.rotation.z = randf_range(-0.22, 0.22)
		blade.material_override = mat
		tuft.add_child(blade)
	return tuft

func _make_flower() -> Node3D:
	var flower := Node3D.new()
	var stem := MeshInstance3D.new()
	var stem_mesh := CylinderMesh.new()
	stem_mesh.top_radius = 0.018
	stem_mesh.bottom_radius = 0.025
	stem_mesh.height = 0.34
	stem.mesh = stem_mesh
	stem.position.y = 0.17
	stem.material_override = _material(Color(0.18, 0.38, 0.17))
	flower.add_child(stem)
	var bloom := MeshInstance3D.new()
	var bloom_mesh := SphereMesh.new()
	bloom_mesh.radius = 0.12
	bloom_mesh.height = 0.16
	bloom.mesh = bloom_mesh
	bloom.position.y = 0.38
	bloom.material_override = _material([Color(0.95, 0.78, 0.38), Color(0.88, 0.55, 0.65), Color(0.88, 0.87, 0.72)][randi() % 3])
	flower.add_child(bloom)
	return flower

func _make_reed() -> Node3D:
	var reed := Node3D.new()
	var mat := ShaderMaterial.new()
	mat.shader = FOLIAGE_SHADER
	mat.set_shader_parameter("leaf_color", Color(0.38, 0.48, 0.25, 1.0))
	mat.set_shader_parameter("wind_strength", 0.18)
	for i in range(4):
		var blade := MeshInstance3D.new()
		var mesh := BoxMesh.new()
		mesh.size = Vector3(0.045, 0.8 + randf() * 0.3, 0.05)
		blade.mesh = mesh
		blade.position = Vector3(randf_range(-0.18, 0.18), mesh.size.y * 0.5, randf_range(-0.15, 0.15))
		blade.rotation.z = randf_range(-0.2, 0.2)
		blade.material_override = mat
		reed.add_child(blade)
	return reed

func _material(color: Color) -> StandardMaterial3D:
	var mat := StandardMaterial3D.new()
	mat.albedo_color = color
	mat.roughness = 0.92
	return mat

func _spawn_player() -> void:
	player = PLAYER_SCENE.instantiate()
	player.position = Vector3(0, _terrain_height(0, 0) + 0.1, 0)
	world_root.add_child(player)

func _on_skill_slot_pressed(slot: int) -> void:
	if player and player.has_method("play_visual_skill"):
		player.play_visual_skill(slot)


func _build_hud() -> void:
	var layer := CanvasLayer.new()
	layer.name = "GameHUD"
	add_child(layer)

	# Region title plaque.
	var title_panel := PanelContainer.new()
	title_panel.position = Vector2(22, 18)
	title_panel.custom_minimum_size = Vector2(232, 66)
	var title_style := StyleBoxFlat.new()
	title_style.bg_color = Color(0.035, 0.075, 0.065, 0.76)
	title_style.border_color = Color(0.69, 0.72, 0.48, 0.65)
	title_style.set_border_width_all(1)
	title_style.set_corner_radius_all(9)
	title_style.content_margin_left = 14
	title_style.content_margin_right = 14
	title_style.content_margin_top = 7
	title_style.content_margin_bottom = 7
	title_panel.add_theme_stylebox_override("panel", title_style)
	layer.add_child(title_panel)
	var title_stack := VBoxContainer.new()
	title_stack.add_theme_constant_override("separation", 1)
	title_panel.add_child(title_stack)
	var title := Label.new()
	title.text = "VALLE ESMERALDA"
	title.add_theme_font_size_override("font_size", 18)
	title.add_theme_color_override("font_color", Color(0.96, 0.91, 0.72))
	title_stack.add_child(title)
	var subtitle := Label.new()
	subtitle.text = "ZONA DE EXPLORACIÓN  •  NIVEL 01"
	subtitle.add_theme_font_size_override("font_size", 9)
	subtitle.add_theme_color_override("font_color", Color(0.66, 0.79, 0.69))
	title_stack.add_child(subtitle)

	# Compact quest objective panel.
	var quest_panel := PanelContainer.new()
	quest_panel.anchor_left = 1.0
	quest_panel.anchor_right = 1.0
	quest_panel.offset_left = -250
	quest_panel.offset_right = -20
	quest_panel.offset_top = 20
	quest_panel.offset_bottom = 88
	var quest_style := StyleBoxFlat.new()
	quest_style.bg_color = Color(0.035, 0.075, 0.065, 0.72)
	quest_style.border_color = Color(0.69, 0.72, 0.48, 0.48)
	quest_style.set_border_width_all(1)
	quest_style.set_corner_radius_all(8)
	quest_style.content_margin_left = 12
	quest_style.content_margin_right = 12
	quest_style.content_margin_top = 7
	quest_style.content_margin_bottom = 7
	quest_panel.add_theme_stylebox_override("panel", quest_style)
	layer.add_child(quest_panel)
	var quest_stack := VBoxContainer.new()
	quest_stack.add_theme_constant_override("separation", 2)
	quest_panel.add_child(quest_stack)
	var quest_heading := Label.new()
	quest_heading.text = "✦  OBJETIVO"
	quest_heading.add_theme_font_size_override("font_size", 10)
	quest_heading.add_theme_color_override("font_color", Color(0.88, 0.77, 0.48))
	quest_stack.add_child(quest_heading)
	var quest_text := Label.new()
	quest_text.text = "Explora el valle"
	quest_text.add_theme_font_size_override("font_size", 13)
	quest_text.add_theme_color_override("font_color", Color(0.91, 0.93, 0.84))
	quest_stack.add_child(quest_text)

	# Player status bars.
	var status_panel := PanelContainer.new()
	status_panel.anchor_left = 1.0
	status_panel.anchor_top = 1.0
	status_panel.anchor_right = 1.0
	status_panel.anchor_bottom = 1.0
	status_panel.offset_left = -218
	status_panel.offset_right = -20
	status_panel.offset_top = -105
	status_panel.offset_bottom = -22
	var status_style := StyleBoxFlat.new()
	status_style.bg_color = Color(0.035, 0.075, 0.065, 0.76)
	status_style.border_color = Color(0.69, 0.72, 0.48, 0.48)
	status_style.set_border_width_all(1)
	status_style.set_corner_radius_all(8)
	status_style.content_margin_left = 12
	status_style.content_margin_right = 12
	status_style.content_margin_top = 8
	status_style.content_margin_bottom = 8
	status_panel.add_theme_stylebox_override("panel", status_style)
	layer.add_child(status_panel)
	var status_stack := VBoxContainer.new()
	status_stack.add_theme_constant_override("separation", 5)
	status_panel.add_child(status_stack)
	status_stack.add_child(_make_status_bar("SALUD", 0.92, Color(0.72, 0.22, 0.19)))
	status_stack.add_child(_make_status_bar("ENERGÍA", 0.78, Color(0.23, 0.58, 0.72)))

	# Compact progression plaque: level and experience are visual placeholders for the later RPG system.
	var progression_panel := PanelContainer.new()
	progression_panel.anchor_left = 0.5
	progression_panel.anchor_right = 0.5
	progression_panel.anchor_top = 1.0
	progression_panel.anchor_bottom = 1.0
	progression_panel.offset_left = -116
	progression_panel.offset_right = 116
	progression_panel.offset_top = -91
	progression_panel.offset_bottom = -48
	var progression_style := StyleBoxFlat.new()
	progression_style.bg_color = Color(0.035, 0.075, 0.065, 0.78)
	progression_style.border_color = Color(0.69, 0.72, 0.48, 0.52)
	progression_style.set_border_width_all(1)
	progression_style.set_corner_radius_all(7)
	progression_style.content_margin_left = 10
	progression_style.content_margin_right = 10
	progression_style.content_margin_top = 5
	progression_style.content_margin_bottom = 5
	progression_panel.add_theme_stylebox_override("panel", progression_style)
	layer.add_child(progression_panel)
	var progression_stack := VBoxContainer.new()
	progression_stack.add_theme_constant_override("separation", 2)
	progression_panel.add_child(progression_stack)
	var progression_heading := Label.new()
	progression_heading.text = "NIVEL 01   •   EXPERIENCIA"
	progression_heading.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	progression_heading.add_theme_font_size_override("font_size", 9)
	progression_heading.add_theme_color_override("font_color", Color(0.94, 0.85, 0.61))
	progression_stack.add_child(progression_heading)
	var experience_bar := ProgressBar.new()
	experience_bar.custom_minimum_size = Vector2(190, 7)
	experience_bar.min_value = 0.0
	experience_bar.max_value = 100.0
	experience_bar.value = 24.0
	experience_bar.show_percentage = false
	var experience_bg := StyleBoxFlat.new()
	experience_bg.bg_color = Color(0.10, 0.13, 0.11, 0.95)
	experience_bg.set_corner_radius_all(3)
	experience_bar.add_theme_stylebox_override("background", experience_bg)
	var experience_fill := StyleBoxFlat.new()
	experience_fill.bg_color = Color(0.76, 0.61, 0.28)
	experience_fill.set_corner_radius_all(3)
	experience_bar.add_theme_stylebox_override("fill", experience_fill)
	progression_stack.add_child(experience_bar)

	# Four reserved skill slots establish the future combat-control layout.
	var skill_panel := PanelContainer.new()
	skill_panel.anchor_left = 1.0
	skill_panel.anchor_top = 1.0
	skill_panel.anchor_right = 1.0
	skill_panel.anchor_bottom = 1.0
	skill_panel.offset_left = -218
	skill_panel.offset_right = -20
	skill_panel.offset_top = -169
	skill_panel.offset_bottom = -113
	var skill_style := StyleBoxFlat.new()
	skill_style.bg_color = Color(0.035, 0.075, 0.065, 0.72)
	skill_style.border_color = Color(0.69, 0.72, 0.48, 0.45)
	skill_style.set_border_width_all(1)
	skill_style.set_corner_radius_all(8)
	skill_style.content_margin_left = 6
	skill_style.content_margin_right = 6
	skill_style.content_margin_top = 5
	skill_style.content_margin_bottom = 5
	skill_panel.add_theme_stylebox_override("panel", skill_style)
	layer.add_child(skill_panel)
	var skill_stack := VBoxContainer.new()
	skill_stack.add_theme_constant_override("separation", 2)
	skill_panel.add_child(skill_stack)
	var skill_heading := Label.new()
	skill_heading.text = "HABILIDADES"
	skill_heading.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	skill_heading.add_theme_font_size_override("font_size", 8)
	skill_heading.add_theme_color_override("font_color", Color(0.88, 0.77, 0.48))
	skill_stack.add_child(skill_heading)
	var skill_row := HBoxContainer.new()
	skill_row.alignment = BoxContainer.ALIGNMENT_CENTER
	skill_row.add_theme_constant_override("separation", 5)
	skill_stack.add_child(skill_row)
	var skill_names := ["Golpe", "Llama", "Escudo", "Curación"]
	var skill_runes := ["✦", "◆", "⬟", "+"]
	var skill_keys := ["1", "2", "3", "4"]
	var skill_colors := [
		Color(0.91, 0.78, 0.48),
		Color(0.96, 0.43, 0.20),
		Color(0.38, 0.70, 0.91),
		Color(0.48, 0.84, 0.61)
	]
	for i in range(skill_names.size()):
		var skill_slot := Button.new()
		skill_slot.custom_minimum_size = Vector2(39, 34)
		skill_slot.text = skill_runes[i] + "\n" + skill_keys[i]
		skill_slot.tooltip_text = skill_names[i] + " • tecla " + skill_keys[i] + " • tocar para mostrar efecto"
		skill_slot.add_theme_font_size_override("font_size", 12)
		skill_slot.add_theme_color_override("font_color", skill_colors[i])
		skill_slot.add_theme_stylebox_override("normal", _class_button_style(Color(0.10, 0.15, 0.13)))
		skill_slot.add_theme_stylebox_override("hover", _class_button_style(Color(0.16, 0.23, 0.18)))
		skill_slot.add_theme_stylebox_override("pressed", _class_button_style(Color(0.22, 0.27, 0.18)))
		skill_slot.pressed.connect(_on_skill_slot_pressed.bind(i))
		skill_row.add_child(skill_slot)

	# Touch movement control.
	var joystick := Control.new()
	joystick.set_script(JOYSTICK_SCRIPT)
	joystick.name = "VirtualJoystick"
	joystick.anchor_left = 0.0
	joystick.anchor_top = 1.0
	joystick.anchor_right = 0.0
	joystick.anchor_bottom = 1.0
	joystick.offset_left = 22
	joystick.offset_top = -184
	joystick.offset_right = 182
	joystick.offset_bottom = -24
	layer.add_child(joystick)
	joystick.direction_changed.connect(_on_joystick_changed)

	interaction_hint = Label.new()
	interaction_hint.name = "InteractionHint"
	interaction_hint.anchor_left = 0.5
	interaction_hint.anchor_right = 0.5
	interaction_hint.anchor_top = 1.0
	interaction_hint.anchor_bottom = 1.0
	interaction_hint.offset_left = -155
	interaction_hint.offset_right = 155
	interaction_hint.offset_top = -151
	interaction_hint.offset_bottom = -126
	interaction_hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	interaction_hint.add_theme_font_size_override("font_size", 11)
	interaction_hint.add_theme_color_override("font_color", Color(0.98, 0.88, 0.60))
	interaction_hint.text = "ACÉRCATE A UN HABITANTE O RECURSO"
	layer.add_child(interaction_hint)

	interaction_button = Button.new()
	interaction_button.name = "InteractButton"
	interaction_button.text = "HABLAR / RECOGER"
	interaction_button.anchor_left = 0.5
	interaction_button.anchor_right = 0.5
	interaction_button.anchor_top = 1.0
	interaction_button.anchor_bottom = 1.0
	interaction_button.offset_left = -78
	interaction_button.offset_right = 78
	interaction_button.offset_top = -119
	interaction_button.offset_bottom = -82
	interaction_button.add_theme_font_size_override("font_size", 10)
	interaction_button.add_theme_color_override("font_color", Color(0.98, 0.91, 0.72))
	interaction_button.add_theme_stylebox_override("normal", _class_button_style(Color(0.12, 0.22, 0.16)))
	interaction_button.add_theme_stylebox_override("hover", _class_button_style(Color(0.18, 0.31, 0.21)))
	interaction_button.disabled = true
	interaction_button.pressed.connect(_interact_with_target)
	layer.add_child(interaction_button)

	var hint := Label.new()
	hint.text = "EXPLORA Y DESCUBRE"
	hint.anchor_left = 0.5
	hint.anchor_right = 0.5
	hint.anchor_top = 1.0
	hint.anchor_bottom = 1.0
	hint.offset_left = -105
	hint.offset_right = 105
	hint.offset_top = -36
	hint.offset_bottom = -16
	hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	hint.add_theme_font_size_override("font_size", 10)
	hint.add_theme_color_override("font_color", Color(0.87, 0.9, 0.78, 0.85))
	layer.add_child(hint)
	_build_inventory_preview(layer)


	# Touch-friendly journal button and a visual-only adventure journal.
	var journal_button := Button.new()
	journal_button.text = "☷  DIARIO"
	journal_button.position = Vector2(22, 94)
	journal_button.custom_minimum_size = Vector2(104, 34)
	journal_button.add_theme_font_size_override("font_size", 11)
	journal_button.add_theme_color_override("font_color", Color(0.91, 0.87, 0.70))
	journal_button.add_theme_stylebox_override("normal", _class_button_style(Color(0.055, 0.12, 0.10)))
	journal_button.add_theme_stylebox_override("hover", _class_button_style(Color(0.10, 0.20, 0.16)))
	journal_button.pressed.connect(_toggle_journal)
	layer.add_child(journal_button)

	journal_panel = PanelContainer.new()
	journal_panel.name = "AdventureJournalPreview"
	journal_panel.anchor_left = 0.5
	journal_panel.anchor_top = 0.5
	journal_panel.anchor_right = 0.5
	journal_panel.anchor_bottom = 0.5
	journal_panel.offset_left = -166
	journal_panel.offset_top = -151
	journal_panel.offset_right = 166
	journal_panel.offset_bottom = 151
	journal_panel.visible = false
	var journal_style := StyleBoxFlat.new()
	journal_style.bg_color = Color(0.025, 0.055, 0.048, 0.96)
	journal_style.border_color = Color(0.76, 0.68, 0.40, 0.88)
	journal_style.set_border_width_all(2)
	journal_style.set_corner_radius_all(12)
	journal_style.content_margin_left = 16
	journal_style.content_margin_right = 16
	journal_style.content_margin_top = 13
	journal_style.content_margin_bottom = 13
	journal_panel.add_theme_stylebox_override("panel", journal_style)
	layer.add_child(journal_panel)
	var journal_stack := VBoxContainer.new()
	journal_stack.add_theme_constant_override("separation", 8)
	journal_panel.add_child(journal_stack)
	var journal_title := Label.new()
	journal_title.text = "DIARIO DE AVENTURAS"
	journal_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	journal_title.add_theme_font_size_override("font_size", 17)
	journal_title.add_theme_color_override("font_color", Color(0.96, 0.86, 0.59))
	journal_stack.add_child(journal_title)
	var journal_subtitle := Label.new()
	journal_subtitle.text = "VALLE ESMERALDA  •  CAPÍTULO 0"
	journal_subtitle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	journal_subtitle.add_theme_font_size_override("font_size", 9)
	journal_subtitle.add_theme_color_override("font_color", Color(0.58, 0.73, 0.63))
	journal_stack.add_child(journal_subtitle)
	var journal_rule := HSeparator.new()
	journal_stack.add_child(journal_rule)
	journal_stack.add_child(_journal_entry("✦  MISIÓN PRINCIPAL", "La señal entre los árboles", "Explora el valle y busca el origen de la runa.", Color(0.91, 0.77, 0.43)))
	journal_stack.add_child(_journal_entry("◇  MISIÓN SECUNDARIA", "Ecos junto a la laguna", "Observa las ruinas y descubre sus símbolos.", Color(0.47, 0.76, 0.83)))
	journal_stack.add_child(_journal_entry("◎  ENCARGO", "Conoce el entorno", "Descubre el arco antiguo y sus alrededores.", Color(0.61, 0.78, 0.56)))
	var journal_reward := Label.new()
	journal_reward.text = "RECOMPENSAS PREVISTAS  •  EXPERIENCIA  •  OBJETOS"
	journal_reward.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	journal_reward.add_theme_font_size_override("font_size", 8)
	journal_reward.add_theme_color_override("font_color", Color(0.78, 0.70, 0.49))
	journal_stack.add_child(journal_reward)
	var close_button := Button.new()
	close_button.text = "CERRAR"
	close_button.custom_minimum_size = Vector2(0, 30)
	close_button.add_theme_font_size_override("font_size", 10)
	close_button.add_theme_stylebox_override("normal", _class_button_style(Color(0.12, 0.18, 0.14)))
	close_button.pressed.connect(_toggle_journal)
	journal_stack.add_child(close_button)

func _journal_entry(category: String, title_text: String, description: String, tint: Color) -> Control:
	var entry := VBoxContainer.new()
	entry.add_theme_constant_override("separation", 2)
	var category_label := Label.new()
	category_label.text = category
	category_label.add_theme_font_size_override("font_size", 9)
	category_label.add_theme_color_override("font_color", tint)
	entry.add_child(category_label)
	var title_label := Label.new()
	title_label.text = title_text
	title_label.add_theme_font_size_override("font_size", 12)
	title_label.add_theme_color_override("font_color", Color(0.93, 0.93, 0.84))
	entry.add_child(title_label)
	var description_label := Label.new()
	description_label.text = description
	description_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	description_label.add_theme_font_size_override("font_size", 9)
	description_label.add_theme_color_override("font_color", Color(0.68, 0.75, 0.68))
	entry.add_child(description_label)
	return entry

func _toggle_journal() -> void:
	if is_instance_valid(journal_panel):
		journal_panel.visible = not journal_panel.visible

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_J:
			_toggle_journal()
		elif event.keycode == KEY_E:
			_interact_with_target()

func _update_interaction_target() -> void:
	if not is_instance_valid(player) or not is_instance_valid(interaction_button):
		return
	var nearest: Node3D = null
	var nearest_distance := 2.65
	for npc in village_npcs:
		if not is_instance_valid(npc):
			continue
		var distance := player.global_position.distance_to(npc.global_position)
		if distance < nearest_distance:
			nearest = npc
			nearest_distance = distance
	for resource in resource_visual_nodes:
		if not is_instance_valid(resource) or resource.get_meta("harvested", false):
			continue
		var distance := player.global_position.distance_to(resource.global_position)
		if distance < nearest_distance:
			nearest = resource
			nearest_distance = distance
	interaction_target = nearest
	interaction_button.disabled = nearest == null
	if nearest == null:
		interaction_button.text = "HABLAR / RECOGER"
		interaction_hint.text = "ACÉRCATE A UN HABITANTE O RECURSO"
	elif nearest.has_meta("npc_id"):
		interaction_button.text = "HABLAR"
		interaction_hint.text = str(nearest.get_meta("display_name", "Habitante")) + "  •  PULSA E"
	else:
		interaction_button.text = "RECOGER"
		var resource_kind := str(nearest.name).get_slice("_", 0)
		var resource_names := {"CrystalNode":"Cristal", "OreVein":"Mineral", "HerbPatch":"Hierba", "MushroomCluster":"Hongos"}
		interaction_hint.text = "RECOGER " + str(resource_names.get(resource_kind, "RECURSO")) + "  •  PULSA E"

func _interact_with_target() -> void:
	if not is_instance_valid(interaction_target) or not is_instance_valid(player):
		return
	if player.global_position.distance_to(interaction_target.global_position) > 2.9:
		return
	if interaction_target.has_meta("npc_id"):
		var npc_id := str(interaction_target.get_meta("npc_id"))
		var npc_name := str(interaction_target.get_meta("display_name", "Habitante"))
		var talks := int(npc_talk_count.get(npc_id, 0))
		var lines := ["El valle parece tranquilo, pero últimamente el silencio llega desde las ruinas.", "Si encuentras una runa extraña, no la fuerces. Primero observa sus símbolos.", "La laguna refleja cosas que no siempre están frente a nosotros."]
		interaction_hint.text = npc_name + ": «" + lines[talks % lines.size()] + "»"
		npc_talk_count[npc_id] = talks + 1
	else:
		var kind := str(interaction_target.name).get_slice("_", 0)
		var resource_names := {"CrystalNode":"Cristal", "OreVein":"Mineral", "HerbPatch":"Hierba", "MushroomCluster":"Hongo"}
		var resource_name := str(resource_names.get(kind, "Recurso"))
		var amount := int(interaction_target.get_meta("resource_count_preview", 1))
		collected_resources[resource_name] = int(collected_resources.get(resource_name, 0)) + amount
		interaction_target.set_meta("harvested", true)
		interaction_target.visible = false
		interaction_hint.text = "+" + str(amount) + " " + resource_name + "  •  RECURSO RECOGIDO"
		interaction_button.disabled = true
		interaction_target = null


func _build_inventory_preview(layer: CanvasLayer) -> void:
	# Inventory presentation only; item counts are illustrative and not connected to gameplay.
	var inventory_button := Button.new()
	inventory_button.text = "▣  MOCHILA"
	inventory_button.position = Vector2(22, 136)
	inventory_button.custom_minimum_size = Vector2(104, 34)
	inventory_button.add_theme_font_size_override("font_size", 11)
	inventory_button.add_theme_color_override("font_color", Color(0.91, 0.87, 0.70))
	inventory_button.add_theme_stylebox_override("normal", _class_button_style(Color(0.055, 0.12, 0.10)))
	inventory_button.add_theme_stylebox_override("hover", _class_button_style(Color(0.10, 0.20, 0.16)))
	inventory_button.pressed.connect(_toggle_inventory)
	layer.add_child(inventory_button)

	inventory_panel = PanelContainer.new()
	inventory_panel.name = "InventoryPreview"
	inventory_panel.anchor_left = 0.5
	inventory_panel.anchor_top = 0.5
	inventory_panel.anchor_right = 0.5
	inventory_panel.anchor_bottom = 0.5
	inventory_panel.offset_left = -170
	inventory_panel.offset_top = -164
	inventory_panel.offset_right = 170
	inventory_panel.offset_bottom = 164
	inventory_panel.visible = false
	inventory_panel.z_index = 20
	var panel_style := StyleBoxFlat.new()
	panel_style.bg_color = Color(0.025, 0.055, 0.048, 0.97)
	panel_style.border_color = Color(0.76, 0.68, 0.40, 0.90)
	panel_style.set_border_width_all(2)
	panel_style.set_corner_radius_all(12)
	panel_style.content_margin_left = 13
	panel_style.content_margin_right = 13
	panel_style.content_margin_top = 12
	panel_style.content_margin_bottom = 12
	inventory_panel.add_theme_stylebox_override("panel", panel_style)
	layer.add_child(inventory_panel)

	var stack := VBoxContainer.new()
	stack.add_theme_constant_override("separation", 7)
	inventory_panel.add_child(stack)
	var heading := Label.new()
	heading.text = "INVENTARIO"
	heading.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	heading.add_theme_font_size_override("font_size", 18)
	heading.add_theme_color_override("font_color", Color(0.96, 0.86, 0.59))
	stack.add_child(heading)
	var capacity := Label.new()
	capacity.text = "MOCHILA  •  08 / 30 ESPACIOS OCUPADOS"
	capacity.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	capacity.add_theme_font_size_override("font_size", 8)
	capacity.add_theme_color_override("font_color", Color(0.62, 0.75, 0.65))
	stack.add_child(capacity)
	var tabs := HBoxContainer.new()
	tabs.alignment = BoxContainer.ALIGNMENT_CENTER
	tabs.add_theme_constant_override("separation", 10)
	stack.add_child(tabs)
	for tab_name in ["TODO", "EQUIPO", "RECURSOS", "CONSUMIBLES"]:
		var tab := Label.new()
		tab.text = tab_name
		tab.add_theme_font_size_override("font_size", 8)
		tab.add_theme_color_override("font_color", Color(0.91, 0.78, 0.48) if tab_name == "TODO" else Color(0.62, 0.72, 0.65))
		tabs.add_child(tab)
	var grid := GridContainer.new()
	grid.columns = 4
	grid.add_theme_constant_override("h_separation", 6)
	grid.add_theme_constant_override("v_separation", 6)
	stack.add_child(grid)
	var item_icons := ["✦", "◈", "❀", "⬟", "♧", "◆", "✧", "●", "⌁", "❖", "♢", "✿"]
	var item_names := ["Cristal", "Mineral", "Flor", "Madera", "Hierba", "Piedra", "Esencia", "Poción", "Hongo", "Ámbar", "Cuero", "Semilla"]
	var item_counts := ["×3", "×5", "×4", "×8", "×6", "×9", "×2", "×1", "×3", "×2", "×4", "×5"]
	var item_colors := [Color(0.50, 0.82, 0.98), Color(0.72, 0.70, 0.64), Color(0.91, 0.62, 0.72), Color(0.72, 0.49, 0.29), Color(0.55, 0.79, 0.48), Color(0.65, 0.68, 0.68), Color(0.70, 0.58, 0.98), Color(0.48, 0.85, 0.62), Color(0.78, 0.62, 0.47), Color(0.94, 0.68, 0.32), Color(0.68, 0.51, 0.38), Color(0.72, 0.84, 0.42)]
	for i in range(item_names.size()):
		var slot := PanelContainer.new()
		slot.custom_minimum_size = Vector2(68, 55)
		var slot_style := StyleBoxFlat.new()
		slot_style.bg_color = Color(0.075, 0.12, 0.10, 0.98)
		slot_style.border_color = Color(0.35, 0.43, 0.34, 0.75)
		slot_style.set_border_width_all(1)
		slot_style.set_corner_radius_all(6)
		slot.add_theme_stylebox_override("panel", slot_style)
		var item_stack := VBoxContainer.new()
		item_stack.add_theme_constant_override("separation", 0)
		slot.add_child(item_stack)
		var icon_label := Label.new()
		icon_label.text = item_icons[i]
		icon_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		icon_label.add_theme_font_size_override("font_size", 17)
		icon_label.add_theme_color_override("font_color", item_colors[i])
		item_stack.add_child(icon_label)
		var name_label := Label.new()
		name_label.text = item_names[i] + " " + item_counts[i]
		name_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		name_label.add_theme_font_size_override("font_size", 8)
		name_label.add_theme_color_override("font_color", Color(0.85, 0.88, 0.79))
		item_stack.add_child(name_label)
		grid.add_child(slot)
	var footer := Label.new()
	footer.text = "OBJETOS DE EJEMPLO  •  DATOS AÚN NO RECOLECTABLES"
	footer.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	footer.add_theme_font_size_override("font_size", 8)
	footer.add_theme_color_override("font_color", Color(0.77, 0.69, 0.48))
	stack.add_child(footer)
	var close_button := Button.new()
	close_button.text = "CERRAR"
	close_button.custom_minimum_size = Vector2(0, 28)
	close_button.add_theme_font_size_override("font_size", 9)
	close_button.add_theme_stylebox_override("normal", _class_button_style(Color(0.12, 0.18, 0.14)))
	close_button.pressed.connect(_toggle_inventory)
	stack.add_child(close_button)

func _toggle_inventory() -> void:
	if is_instance_valid(inventory_panel):
		inventory_panel.visible = not inventory_panel.visible

func _make_status_bar(caption: String, amount: float, tint: Color) -> Control:
	var group := VBoxContainer.new()
	group.add_theme_constant_override("separation", 2)
	var label := Label.new()
	label.text = caption
	label.add_theme_font_size_override("font_size", 9)
	label.add_theme_color_override("font_color", Color(0.82, 0.86, 0.78))
	group.add_child(label)
	var bar := ProgressBar.new()
	bar.custom_minimum_size = Vector2(170, 9)
	bar.min_value = 0.0
	bar.max_value = 1.0
	bar.value = amount
	bar.show_percentage = false
	var background := StyleBoxFlat.new()
	background.bg_color = Color(0.10, 0.13, 0.11, 0.95)
	background.set_corner_radius_all(4)
	bar.add_theme_stylebox_override("background", background)
	var fill := StyleBoxFlat.new()
	fill.bg_color = tint
	fill.set_corner_radius_all(4)
	bar.add_theme_stylebox_override("fill", fill)
	group.add_child(bar)
	return group

func _on_joystick_changed(value: Vector2) -> void:
	if is_instance_valid(player):
		player.set_move_input(value)


func _build_class_selection() -> void:
	# Initial class-choice overlay. The selected class is stored on the player for future systems.
	var overlay := Control.new()
	overlay.name = "ClassSelection"
	overlay.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	overlay.z_index = 100
	add_child(overlay)

	var shade := ColorRect.new()
	shade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	shade.color = Color(0.012, 0.025, 0.022, 0.90)
	shade.mouse_filter = Control.MOUSE_FILTER_STOP
	overlay.add_child(shade)

	var center := CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	overlay.add_child(center)

	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(310, 330)
	var panel_style := StyleBoxFlat.new()
	panel_style.bg_color = Color(0.045, 0.085, 0.071, 0.98)
	panel_style.border_color = Color(0.75, 0.67, 0.40, 0.95)
	panel_style.set_border_width_all(2)
	panel_style.set_corner_radius_all(14)
	panel_style.content_margin_left = 18
	panel_style.content_margin_right = 18
	panel_style.content_margin_top = 18
	panel_style.content_margin_bottom = 18
	panel.add_theme_stylebox_override("panel", panel_style)
	center.add_child(panel)

	var stack := VBoxContainer.new()
	stack.add_theme_constant_override("separation", 10)
	panel.add_child(stack)

	var eyebrow := Label.new()
	eyebrow.text = "COMIENZA TU AVENTURA"
	eyebrow.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	eyebrow.add_theme_font_size_override("font_size", 10)
	eyebrow.add_theme_color_override("font_color", Color(0.77, 0.72, 0.53))
	stack.add_child(eyebrow)

	var heading := Label.new()
	heading.text = "ELIGE TU CLASE"
	heading.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	heading.add_theme_font_size_override("font_size", 23)
	heading.add_theme_color_override("font_color", Color(0.97, 0.91, 0.72))
	stack.add_child(heading)

	var intro := Label.new()
	intro.text = "Tu elección definirá tu estilo de combate."
	intro.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	intro.add_theme_font_size_override("font_size", 11)
	intro.add_theme_color_override("font_color", Color(0.72, 0.80, 0.72))
	stack.add_child(intro)

	var paladin := Button.new()
	paladin.custom_minimum_size = Vector2(0, 88)
	paladin.text = "✦  PALADÍN\nEspada y escudo • Defensa • Luz"
	paladin.add_theme_font_size_override("font_size", 15)
	paladin.add_theme_color_override("font_color", Color(0.98, 0.88, 0.59))
	paladin.add_theme_stylebox_override("normal", _class_button_style(Color(0.30, 0.23, 0.12)))
	paladin.add_theme_stylebox_override("hover", _class_button_style(Color(0.42, 0.32, 0.16)))
	paladin.add_theme_stylebox_override("pressed", _class_button_style(Color(0.22, 0.18, 0.11)))
	stack.add_child(paladin)
	paladin.pressed.connect(func(): _select_class("paladin", overlay))

	var mage := Button.new()
	mage.custom_minimum_size = Vector2(0, 88)
	mage.text = "✧  MAGO\nBastón • Magia elemental • Daño"
	mage.add_theme_font_size_override("font_size", 15)
	mage.add_theme_color_override("font_color", Color(0.70, 0.84, 1.0))
	mage.add_theme_stylebox_override("normal", _class_button_style(Color(0.13, 0.22, 0.39)))
	mage.add_theme_stylebox_override("hover", _class_button_style(Color(0.18, 0.31, 0.52)))
	mage.add_theme_stylebox_override("pressed", _class_button_style(Color(0.10, 0.17, 0.30)))
	stack.add_child(mage)
	mage.pressed.connect(func(): _select_class("mage", overlay))

	var note := Label.new()
	note.text = "Podrás ampliar tus habilidades al subir de nivel."
	note.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	note.add_theme_font_size_override("font_size", 9)
	note.add_theme_color_override("font_color", Color(0.62, 0.70, 0.64))
	stack.add_child(note)

func _class_button_style(tint: Color) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = tint
	style.border_color = tint.lightened(0.38)
	style.set_border_width_all(1)
	style.set_corner_radius_all(9)
	style.content_margin_left = 12
	style.content_margin_right = 12
	style.content_margin_top = 8
	style.content_margin_bottom = 8
	return style

func _select_class(class_id: String, overlay: Control) -> void:
	if is_instance_valid(player):
		player.set_meta("class_id", class_id)
		player.set_meta("class_name", "Paladín" if class_id == "paladin" else "Mago")
		player.set_meta("class_selected", true)
		player.apply_class_visual(class_id)
	overlay.queue_free()


func _build_monster_roster() -> void:
	# Early-region creature showcase. These are visual/ambient prototypes, not combat actors yet.
	var roster := [
		{"id":"mossling","name":"Musguito","kind":0,"pos":Vector2(-19.0, -8.0),"color":Color(0.31,0.57,0.30),"scale":1.0},
		{"id":"ember_beetle","name":"Escarabajo Brasa","kind":1,"pos":Vector2(17.5, 10.0),"color":Color(0.78,0.31,0.13),"scale":0.9},
		{"id":"dusk_wolf","name":"Lobo del Ocaso","kind":2,"pos":Vector2(-17.0, 17.0),"color":Color(0.35,0.38,0.43),"scale":1.15},
		{"id":"crystal_wisp","name":"Luz de Cristal","kind":3,"pos":Vector2(18.0, -17.0),"color":Color(0.30,0.76,0.95),"scale":0.82},
		{"id":"sporecap","name":"Hongo Errante","kind":4,"pos":Vector2(-19.0, -18.0),"color":Color(0.65,0.42,0.72),"scale":0.95},
		{"id":"thorn_toad","name":"Sapo Espinaviva","kind":5,"pos":Vector2(14.0, 19.0),"color":Color(0.49,0.55,0.26),"scale":1.05}
	]
	for i in range(roster.size()):
		var data: Dictionary = roster[i]
		var p: Vector2 = data["pos"]
		var creature := _make_monster_visual(int(data["kind"]), str(data["id"]), data["color"], float(data["scale"]))
		creature.position = Vector3(p.x, _terrain_height(p.x, p.y), p.y)
		creature.set_meta("creature_id", data["id"])
		creature.set_meta("display_name", data["name"])
		creature.set_meta("home_position", creature.position)
		creature.set_meta("motion_rate", 0.62 + float(i % 3) * 0.16)
		creature.set_meta("wander_x", 0.30 + float(i % 2) * 0.16)
		creature.set_meta("wander_z", 0.24 + float(i % 3) * 0.10)
		creature.set_meta("bob_height", 0.035 if int(data["kind"]) in [0,3,4] else 0.012)
		creature.set_meta("combat_ready", false)
		monster_nodes.append(creature)
		world_root.add_child(creature)

func _make_monster_visual(kind: int, creature_id: String, tint: Color, size_factor: float) -> Node3D:
	var root := Node3D.new()
	root.name = "Creature_" + creature_id
	root.scale = Vector3.ONE * size_factor
	var hide := _material(tint)
	var dark := _material(tint.darkened(0.42))
	var accent := _material(tint.lightened(0.28))
	var body := MeshInstance3D.new()
	body.name = "Body"
	var body_mesh := SphereMesh.new()
	body_mesh.radial_segments = 9
	body_mesh.rings = 5
	if kind == 2:
		body_mesh.radius = 0.38
		body_mesh.height = 0.72
		body.scale = Vector3(1.0, 0.82, 1.45)
	elif kind == 1:
		body_mesh.radius = 0.34
		body_mesh.height = 0.48
		body.scale = Vector3(1.0, 0.72, 1.25)
	elif kind == 3:
		body_mesh.radius = 0.30
		body_mesh.height = 0.58
	else:
		body_mesh.radius = 0.36
		body_mesh.height = 0.62
	body.mesh = body_mesh
	body.position.y = 0.42
	body.material_override = hide
	root.add_child(body)
	var head := MeshInstance3D.new()
	head.name = "Head"
	var head_mesh := SphereMesh.new()
	head_mesh.radius = 0.20 if kind != 2 else 0.23
	head_mesh.height = 0.34
	head_mesh.radial_segments = 8
	head_mesh.rings = 4
	head.mesh = head_mesh
	head.position = Vector3(0, 0.53, -0.32)
	head.material_override = hide
	root.add_child(head)
	if kind == 0:
		for j in range(3):
			var leaf := MeshInstance3D.new()
			var leaf_mesh := PrismMesh.new()
			leaf_mesh.size = Vector3(0.16, 0.38, 0.12)
			leaf.mesh = leaf_mesh
			leaf.position = Vector3((float(j)-1.0)*0.20, 0.73, 0.03)
			leaf.rotation.z = (float(j)-1.0)*0.42
			leaf.material_override = accent
			root.add_child(leaf)
	elif kind == 1:
		for j in range(6):
			var leg := MeshInstance3D.new()
			var leg_mesh := CylinderMesh.new()
			leg_mesh.top_radius = 0.035
			leg_mesh.bottom_radius = 0.045
			leg_mesh.height = 0.28
			leg.name = "Leg%d" % j
			leg.mesh = leg_mesh
			leg.position = Vector3(-0.31 if j < 3 else 0.31, 0.26, (float(j % 3)-1.0)*0.20)
			leg.rotation.z = -0.65 if j < 3 else 0.65
			leg.material_override = dark
			root.add_child(leg)
		for side in [-1.0,1.0]:
			var horn := MeshInstance3D.new()
			var horn_mesh := PrismMesh.new()
			horn_mesh.size = Vector3(0.14,0.30,0.12)
			horn.mesh = horn_mesh
			horn.position = Vector3(side*0.19,0.60,-0.38)
			horn.material_override = accent
			root.add_child(horn)
	elif kind == 2:
		for side in [-1.0,1.0]:
			var ear := MeshInstance3D.new()
			var ear_mesh := PrismMesh.new()
			ear_mesh.size = Vector3(0.15,0.34,0.13)
			ear.name = "EarLeft" if side < 0.0 else "EarRight"
			ear.mesh = ear_mesh
			ear.position = Vector3(side*0.15,0.79,-0.34)
			ear.material_override = dark
			root.add_child(ear)
	elif kind == 3:
		var halo := MeshInstance3D.new()
		halo.name = "Halo"
		var halo_mesh := TorusMesh.new()
		halo_mesh.inner_radius = 0.35
		halo_mesh.outer_radius = 0.39
		halo.mesh = halo_mesh
		halo.position.y = 0.42
		halo.rotation.x = PI*0.5
		halo.material_override = accent
		root.add_child(halo)
		body.position.y = 0.52
	elif kind == 4:
		var cap := MeshInstance3D.new()
		cap.name = "SporeCap"
		var cap_mesh := SphereMesh.new()
		cap_mesh.radius = 0.42
		cap_mesh.height = 0.22
		cap.mesh = cap_mesh
		cap.position.y = 0.79
		cap.scale = Vector3(1.3,0.65,1.1)
		cap.material_override = accent
		root.add_child(cap)
		for j in range(4):
			var spot := MeshInstance3D.new()
			var spot_mesh := SphereMesh.new()
			spot_mesh.radius = 0.055
			spot.mesh = spot_mesh
			spot.position = Vector3(cos(float(j)*1.57)*0.25,0.88,sin(float(j)*1.57)*0.20)
			spot.material_override = dark
			root.add_child(spot)
	elif kind == 5:
		for side in [-1.0,1.0]:
			var eye := MeshInstance3D.new()
			var eye_mesh := SphereMesh.new()
			eye_mesh.radius = 0.055
			eye.name = "EyeLeft" if side < 0.0 else "EyeRight"
			eye.mesh = eye_mesh
			eye.position = Vector3(side*0.15,0.72,-0.43)
			eye.material_override = accent
			root.add_child(eye)
		for j in range(3):
			var spine := MeshInstance3D.new()
			var spine_mesh := PrismMesh.new()
			spine_mesh.size = Vector3(0.14,0.22,0.12)
			spine.mesh = spine_mesh
			spine.position = Vector3((float(j)-1.0)*0.20,0.75,0.12)
			spine.material_override = dark
			root.add_child(spine)
	return root



var medium_creature_nodes: Array[Node3D] = []

func _build_medium_creature_family() -> void:
	# Medium-sized herbivores and territorial beasts add a second scale of life.
	var roster := [
		{"id":"brambleback","name":"Jabalí Zarzal","kind":0,"pos":Vector2(-21.0,2.0),"color":Color(0.43,0.29,0.20),"scale":1.35},
		{"id":"moonhorn","name":"Ciervo Lunaclara","kind":1,"pos":Vector2(20.0,-9.0),"color":Color(0.62,0.48,0.34),"scale":1.42},
		{"id":"marshstrider","name":"Zancudo de la Laguna","kind":2,"pos":Vector2(7.0,20.0),"color":Color(0.36,0.48,0.43),"scale":1.28}
	]
	for i in range(roster.size()):
		var data: Dictionary = roster[i]
		var p: Vector2 = data["pos"]
		var beast := _make_medium_creature(int(data["kind"]), data["color"])
		beast.name = "Creature_" + str(data["id"])
		beast.position = Vector3(p.x, _terrain_height(p.x,p.y), p.y)
		beast.scale = Vector3.ONE * float(data["scale"])
		beast.set_meta("creature_id", data["id"])
		beast.set_meta("display_name", data["name"])
		beast.set_meta("home_x", p.x)
		beast.set_meta("home_z", p.y)
		beast.set_meta("motion_rate", 0.48 + float(i) * 0.09)
		beast.set_meta("wander", 0.42 + float(i) * 0.12)
		beast.set_meta("bounce", 0.025 if int(data["kind"]) != 2 else 0.045)
		beast.set_meta("combat_ready", false)
		world_root.add_child(beast)
		medium_creature_nodes.append(beast)

func _make_medium_creature(kind: int, tint: Color) -> Node3D:
	var root := Node3D.new()
	var hide := _material(tint)
	var dark := _material(tint.darkened(0.42))
	var accent := _material(tint.lightened(0.30))
	var body := MeshInstance3D.new()
	body.name = "Body"
	var bm := SphereMesh.new()
	bm.radial_segments = 10
	bm.rings = 6
	bm.radius = 0.52 if kind != 2 else 0.40
	bm.height = 0.78 if kind != 2 else 0.92
	body.mesh = bm
	body.position = Vector3(0,0.72,0.02)
	body.scale = Vector3(1.0,0.92,1.48) if kind != 2 else Vector3(0.78,1.0,1.55)
	body.material_override = hide
	root.add_child(body)
	var head := MeshInstance3D.new()
	head.name = "Head"
	var hm := SphereMesh.new()
	hm.radius = 0.29 if kind != 2 else 0.23
	hm.height = 0.48
	head.mesh = hm
	head.position = Vector3(0,0.91,-0.62)
	head.material_override = hide
	root.add_child(head)
	# A pivoted tail gives each medium creature a readable secondary motion.
	var tail := Node3D.new()
	tail.name = "Tail"
	tail.position = Vector3(0, 0.76, 0.68)
	var tail_mesh := MeshInstance3D.new()
	var tail_shape := SphereMesh.new()
	tail_shape.radius = 0.12 if kind != 2 else 0.085
	tail_shape.height = 0.48 if kind != 2 else 0.34
	tail_mesh.mesh = tail_shape
	tail_mesh.scale = Vector3(0.72, 1.0, 0.72)
	tail_mesh.rotation.x = -0.75
	tail_mesh.position.z = 0.18
	tail_mesh.material_override = dark
	tail.add_child(tail_mesh)
	root.add_child(tail)
	if kind != 2:
		for side in [-1.0, 1.0]:
			var ear := MeshInstance3D.new()
			ear.name = "EarLeft" if side < 0.0 else "EarRight"
			var ear_mesh := SphereMesh.new()
			ear_mesh.radius = 0.105 if kind == 0 else 0.12
			ear_mesh.height = 0.22 if kind == 0 else 0.26
			ear.mesh = ear_mesh
			ear.position = Vector3(side * 0.24, 1.05, -0.58)
			ear.scale = Vector3(0.75, 1.0, 0.52)
			ear.material_override = hide
			root.add_child(ear)
	for i in range(4):
		var leg := MeshInstance3D.new()
		leg.name = "Leg%d" % i
		var lm := CylinderMesh.new()
		lm.top_radius = 0.09 if kind != 2 else 0.055
		lm.bottom_radius = 0.075 if kind != 2 else 0.045
		lm.height = 0.66 if kind != 2 else 0.95
		leg.mesh = lm
		var side := -1.0 if i < 2 else 1.0
		var fore := -0.43 if i % 2 == 0 else 0.48
		leg.position = Vector3(side*0.30,0.34 if kind != 2 else 0.48,fore)
		leg.material_override = dark
		root.add_child(leg)
	if kind == 0:
		# Brambleback boar: curved tusks and a ridge of thorn-like bristles.
		for side in [-1.0,1.0]:
			var tusk := MeshInstance3D.new()
			var tm := CylinderMesh.new()
			tm.top_radius = 0.012
			tm.bottom_radius = 0.075
			tm.height = 0.32
			tusk.mesh = tm
			tusk.position = Vector3(side*0.22,0.68,-0.88)
			tusk.rotation.z = side*0.32
			tusk.material_override = accent
			root.add_child(tusk)
		for j in range(5):
			var bristle := MeshInstance3D.new()
			var pm := PrismMesh.new()
			pm.size = Vector3(0.14,0.28,0.12)
			bristle.mesh = pm
			bristle.position = Vector3(0,1.12,float(j)*0.20-0.32)
			bristle.material_override = dark
			root.add_child(bristle)
	elif kind == 1:
		# Moonhorn stag: branching antlers and a pale throat bib.
		var bib := MeshInstance3D.new()
		var bib_mesh := SphereMesh.new()
		bib_mesh.radius = 0.20
		bib.mesh = bib_mesh
		bib.position = Vector3(0,0.74,-0.80)
		bib.scale = Vector3(0.9,1.2,0.55)
		bib.material_override = accent
		root.add_child(bib)
		for side in [-1.0,1.0]:
			var antler := MeshInstance3D.new()
			var am := CylinderMesh.new()
			am.top_radius = 0.025
			am.bottom_radius = 0.055
			am.height = 0.72
			antler.mesh = am
			antler.position = Vector3(side*0.18,1.40,-0.62)
			antler.rotation.z = side*0.30
			antler.material_override = accent
			root.add_child(antler)
			for branch in range(2):
				var tine := MeshInstance3D.new()
				var tm := CylinderMesh.new()
				tm.top_radius = 0.012
				tm.bottom_radius = 0.035
				tm.height = 0.30
				tine.mesh = tm
				tine.position = Vector3(side*(0.31+float(branch)*0.10),1.54+float(branch)*0.17,-0.62)
				tine.rotation.z = side*0.85
				tine.material_override = accent
				root.add_child(tine)
	else:
		# Marsh strider: long neck, narrow head and broad splayed feet.
		var neck := MeshInstance3D.new()
		var nm := CylinderMesh.new()
		nm.top_radius = 0.11
		nm.bottom_radius = 0.16
		nm.height = 0.72
		neck.mesh = nm
		neck.position = Vector3(0,1.22,-0.48)
		neck.rotation.x = -0.22
		neck.material_override = hide
		root.add_child(neck)
		for side in [-1.0,1.0]:
			var toe := MeshInstance3D.new()
			var tm := BoxMesh.new()
			tm.size = Vector3(0.22,0.08,0.34)
			toe.mesh = tm
			toe.position = Vector3(side*0.30,0.08,-0.08)
			toe.material_override = dark
			root.add_child(toe)
	return root


func _build_resource_visuals() -> void:
	# Distinct environmental resource props. These are visual landmarks only;
	# harvesting, inventory rewards and respawn are intentionally not connected yet.
	var deposits := [
		{"kind": "CrystalNode", "position": Vector2(-6.8, -10.5), "color": Color(0.28, 0.78, 0.96), "count": 3},
		{"kind": "CrystalNode", "position": Vector2(17.0, -4.0), "color": Color(0.62, 0.48, 0.96), "count": 2},
		{"kind": "OreVein", "position": Vector2(-18.0, 5.5), "color": Color(0.68, 0.72, 0.75), "count": 4},
		{"kind": "OreVein", "position": Vector2(5.0, 18.0), "color": Color(0.82, 0.57, 0.32), "count": 3},
		{"kind": "HerbPatch", "position": Vector2(-3.5, 17.0), "color": Color(0.48, 0.83, 0.43), "count": 5},
		{"kind": "HerbPatch", "position": Vector2(19.0, -15.0), "color": Color(0.72, 0.80, 0.38), "count": 4},
		{"kind": "MushroomCluster", "position": Vector2(-17.0, -15.0), "color": Color(0.78, 0.48, 0.37), "count": 3},
		{"kind": "MushroomCluster", "position": Vector2(2.5, -19.0), "color": Color(0.66, 0.48, 0.79), "count": 4}
	]
	for i in range(deposits.size()):
		var data: Dictionary = deposits[i]
		var p: Vector2 = data["position"]
		var node := _make_resource_visual(str(data["kind"]), data["color"], i)
		node.position = Vector3(p.x, _terrain_height(p.x, p.y), p.y)
		node.set_meta("ground_y", node.position.y)
		node.set_meta("resource_count_preview", data["count"])
		node.set_meta("spin_speed", 0.12 if data["kind"] == "CrystalNode" else 0.025)
		world_root.add_child(node)
		resource_visual_nodes.append(node)

func _make_resource_visual(kind: String, tint: Color, index: int) -> Node3D:
	var root := Node3D.new()
	root.name = "%s_%02d" % [kind, index]
	var stem_mat := _material(Color(0.30, 0.23, 0.15))
	var leaf_mat := _material(tint.darkened(0.18))
	var accent_mat := _material(tint)
	if kind == "CrystalNode":
		for j in range(3):
			var shard := MeshInstance3D.new()
			var prism := PrismMesh.new()
			prism.size = Vector3(0.28 + float(j) * 0.07, 0.55 + float(j % 2) * 0.22, 0.25)
			shard.mesh = prism
			shard.position = Vector3((float(j) - 1.0) * 0.22, 0.42 + float(j % 2) * 0.10, 0.0)
			shard.rotation = Vector3(0.12, float(j) * 0.8, 0.18 * float(j - 1))
			shard.material_override = accent_mat
			root.add_child(shard)
		var core := MeshInstance3D.new()
		var core_mesh := SphereMesh.new()
		core_mesh.radius = 0.11
		core_mesh.height = 0.22
		core.mesh = core_mesh
		core.name = "GlowCore"
		core.position.y = 0.46
		var glow_mat := StandardMaterial3D.new()
		glow_mat.albedo_color = tint.lightened(0.25)
		glow_mat.emission_enabled = true
		glow_mat.emission = tint
		glow_mat.emission_energy_multiplier = 1.35
		core.material_override = glow_mat
		root.add_child(core)
	elif kind == "OreVein":
		for j in range(5):
			var rock := MeshInstance3D.new()
			var mesh := SphereMesh.new()
			mesh.radius = 0.23 + float(j % 3) * 0.055
			mesh.height = mesh.radius * 1.55
			mesh.radial_segments = 7
			mesh.rings = 4
			rock.mesh = mesh
			rock.position = Vector3(cos(float(j) * 1.25) * 0.34, mesh.radius * 0.52, sin(float(j) * 1.25) * 0.28)
			rock.scale = Vector3(1.25, 0.78, 1.0)
			rock.material_override = stem_mat if j % 2 == 0 else accent_mat
			root.add_child(rock)
		var seam := MeshInstance3D.new()
		var seam_mesh := BoxMesh.new()
		seam_mesh.size = Vector3(0.48, 0.045, 0.07)
		seam.mesh = seam_mesh
		seam.position.y = 0.34
		seam.rotation.z = -0.22
		seam.material_override = accent_mat
		root.add_child(seam)
	elif kind == "HerbPatch":
		for j in range(7):
			var blade := MeshInstance3D.new()
			var blade_mesh := PrismMesh.new()
			blade_mesh.size = Vector3(0.12, 0.52 + float(j % 3) * 0.12, 0.10)
			blade.mesh = blade_mesh
			blade.position = Vector3(cos(float(j) * 0.9) * 0.22, 0.24, sin(float(j) * 0.9) * 0.22)
			blade.rotation.z = float(j % 3 - 1) * 0.28
			blade.material_override = leaf_mat if j % 2 == 0 else accent_mat
			root.add_child(blade)
		var bloom := MeshInstance3D.new()
		var bloom_mesh := SphereMesh.new()
		bloom_mesh.radius = 0.10
		bloom_mesh.height = 0.16
		bloom.mesh = bloom_mesh
		bloom.position.y = 0.57
		bloom.material_override = accent_mat
		root.add_child(bloom)
	else:
		for j in range(3):
			var stalk := MeshInstance3D.new()
			var stalk_mesh := CylinderMesh.new()
			stalk_mesh.top_radius = 0.055
			stalk_mesh.bottom_radius = 0.075
			stalk_mesh.height = 0.24 + float(j % 2) * 0.08
			stalk.mesh = stalk_mesh
			stalk.position = Vector3((float(j) - 1.0) * 0.22, stalk_mesh.height * 0.5, 0.0)
			stalk.material_override = stem_mat
			root.add_child(stalk)
			var cap := MeshInstance3D.new()
			var cap_mesh := SphereMesh.new()
			cap_mesh.radius = 0.16 + float(j % 2) * 0.035
			cap_mesh.height = 0.12
			cap.mesh = cap_mesh
			cap.position = stalk.position + Vector3(0, stalk_mesh.height * 0.5 + 0.035, 0)
			cap.material_override = accent_mat
			root.add_child(cap)
	return root



func _build_pond_life() -> void:
	# Small fish add motion and scale cues beneath the pond surface.
	var entries := [
		{"color": Color(0.88, 0.62, 0.31), "x": 9.2, "z": 4.4, "rx": 0.72, "rz": 0.42, "rate": 0.72},
		{"color": Color(0.46, 0.68, 0.72), "x": 10.8, "z": 5.5, "rx": 0.82, "rz": 0.48, "rate": 0.58},
		{"color": Color(0.72, 0.76, 0.53), "x": 9.8, "z": 5.8, "rx": 0.55, "rz": 0.32, "rate": 0.86},
		{"color": Color(0.67, 0.49, 0.72), "x": 10.4, "z": 4.1, "rx": 0.64, "rz": 0.36, "rate": 0.66}
	]
	for i in range(entries.size()):
		var data: Dictionary = entries[i]
		var fish := Node3D.new()
		fish.name = "PondFish_%02d" % i
		var body := MeshInstance3D.new()
		var body_mesh := SphereMesh.new()
		body_mesh.radius = 0.19 if i % 2 == 0 else 0.16
		body_mesh.height = body_mesh.radius * 1.55
		body_mesh.radial_segments = 10
		body_mesh.rings = 6
		body.mesh = body_mesh
		body.scale = Vector3(1.45, 0.82, 0.82)
		body.material_override = _material(data["color"])
		fish.add_child(body)
		var tail := MeshInstance3D.new()
		var tail_mesh := PrismMesh.new()
		tail_mesh.size = Vector3(0.24, 0.25, 0.07)
		tail.mesh = tail_mesh
		tail.name = "Tail"
		tail.position.x = -0.28
		tail.rotation.z = PI * 0.5
		tail.material_override = _material(data["color"].darkened(0.16))
		fish.add_child(tail)
		var dorsal := MeshInstance3D.new()
		var dorsal_mesh := PrismMesh.new()
		dorsal_mesh.size = Vector3(0.16, 0.12, 0.05)
		dorsal.mesh = dorsal_mesh
		dorsal.name = "DorsalFin"
		dorsal.position.y = 0.13
		dorsal.material_override = _material(data["color"].darkened(0.10))
		fish.add_child(dorsal)
		for side in [-1.0, 1.0]:
			var eye := MeshInstance3D.new()
			var eye_mesh := SphereMesh.new()
			eye_mesh.radius = 0.025
			eye_mesh.height = 0.05
			eye.mesh = eye_mesh
			eye.position = Vector3(0.16, 0.025, side * 0.105)
			eye.material_override = _material(Color(0.08, 0.10, 0.12))
			fish.add_child(eye)
		fish.set_meta("center_x", float(data["x"]))
		fish.set_meta("center_z", float(data["z"]))
		fish.set_meta("water_y", _terrain_height(float(data["x"]), float(data["z"])) + 0.18)
		fish.set_meta("radius_x", float(data["rx"]))
		fish.set_meta("radius_z", float(data["rz"]))
		fish.set_meta("swim_rate", float(data["rate"]))
		fish.position = Vector3(float(data["x"]), float(fish.get_meta("water_y")), float(data["z"]))
		world_root.add_child(fish)
		fish_nodes.append(fish)

	# Two moss-backed pond turtles rest and paddle near the shoreline.
	for i in range(2):
		var turtle := Node3D.new()
		turtle.name = "MossTurtle_%02d" % i
		var shell_mat := _material(Color(0.25 + float(i) * 0.06, 0.36, 0.25))
		var belly_mat := _material(Color(0.66, 0.57, 0.39))
		var skin_mat := _material(Color(0.39, 0.53, 0.34))
		var shell := MeshInstance3D.new()
		var shell_mesh := SphereMesh.new()
		shell_mesh.radius = 0.38
		shell_mesh.height = 0.36
		shell_mesh.radial_segments = 12
		shell_mesh.rings = 6
		shell.mesh = shell_mesh
		shell.scale = Vector3(1.0, 0.82, 1.18)
		shell.position.y = 0.20
		shell.material_override = shell_mat
		turtle.add_child(shell)
		var belly := MeshInstance3D.new()
		var belly_mesh := SphereMesh.new()
		belly_mesh.radius = 0.31
		belly_mesh.height = 0.16
		belly.mesh = belly_mesh
		belly.scale = Vector3(1.0, 0.45, 1.12)
		belly.position.y = 0.08
		belly.material_override = belly_mat
		turtle.add_child(belly)
		var head := MeshInstance3D.new()
		var head_mesh := SphereMesh.new()
		head_mesh.radius = 0.15
		head_mesh.height = 0.20
		head.mesh = head_mesh
		head.name = "Head"
		head.position = Vector3(0.0, 0.18, 0.43)
		head.material_override = skin_mat
		turtle.add_child(head)
		for leg_index in range(4):
			var flipper := MeshInstance3D.new()
			var flipper_mesh := SphereMesh.new()
			flipper_mesh.radius = 0.13
			flipper_mesh.height = 0.10
			flipper.mesh = flipper_mesh
			flipper.name = "Flipper%d" % leg_index
			var side := -1.0 if leg_index % 2 == 0 else 1.0
			var front := 1.0 if leg_index < 2 else -1.0
			flipper.position = Vector3(side * 0.27, 0.06, front * 0.23)
			flipper.material_override = skin_mat
			turtle.add_child(flipper)
		for spot_index in range(5):
			var spot := MeshInstance3D.new()
			var spot_mesh := SphereMesh.new()
			spot_mesh.radius = 0.045
			spot_mesh.height = 0.025
			spot.mesh = spot_mesh
			spot.position = Vector3(cos(float(spot_index) * 1.25) * 0.19, 0.40, sin(float(spot_index) * 1.25) * 0.22)
			spot.material_override = _material(Color(0.48, 0.57, 0.31))
			turtle.add_child(spot)
		var tx := 6.5 + float(i) * 6.8
		var tz := 5.4 + float(i) * 0.6
		turtle.position = Vector3(tx, _terrain_height(tx, tz) + 0.035, tz)
		turtle.rotation.y = -0.35 if i == 0 else 2.55
		turtle.set_meta("home_x", tx)
		turtle.set_meta("home_z", tz)
		turtle.set_meta("heading", turtle.rotation.y)
		turtle.set_meta("motion_rate", 0.48 + float(i) * 0.08)
		world_root.add_child(turtle)
		turtle_nodes.append(turtle)

	# Dragonflies patrol the pond edge at different heights and speeds.
	var dragonfly_data := [
		{"x": 6.7, "z": 3.2, "y": 1.18, "color": Color(0.28, 0.72, 0.78)},
		{"x": 12.8, "z": 6.6, "y": 1.42, "color": Color(0.72, 0.55, 0.28)},
		{"x": 8.0, "z": 7.4, "y": 1.05, "color": Color(0.48, 0.68, 0.48)}
	]
	for i in range(dragonfly_data.size()):
		var data: Dictionary = dragonfly_data[i]
		var insect := Node3D.new()
		insect.name = "PondDragonfly_%02d" % i
		var body_mat := _material(data["color"])
		var dark_mat := _material(data["color"].darkened(0.38))
		var body := MeshInstance3D.new()
		var body_mesh := CapsuleMesh.new()
		body_mesh.radius = 0.045
		body_mesh.height = 0.48
		body.mesh = body_mesh
		body.rotation.x = PI * 0.5
		body.material_override = body_mat
		insect.add_child(body)
		var abdomen := MeshInstance3D.new()
		var abdomen_mesh := CapsuleMesh.new()
		abdomen_mesh.radius = 0.035
		abdomen_mesh.height = 0.34
		abdomen.mesh = abdomen_mesh
		abdomen.name = "Abdomen"
		abdomen.position.z = -0.32
		abdomen.rotation.x = PI * 0.5
		abdomen.material_override = dark_mat
		insect.add_child(abdomen)
		for side in [-1.0, 1.0]:
			var eye := MeshInstance3D.new()
			var eye_mesh := SphereMesh.new()
			eye_mesh.radius = 0.065
			eye_mesh.height = 0.10
			eye.mesh = eye_mesh
			eye.position = Vector3(side * 0.065, 0.025, 0.18)
			eye.material_override = dark_mat
			insect.add_child(eye)
		for side in [-1.0, 1.0]:
			var wing := MeshInstance3D.new()
			var wing_mesh := BoxMesh.new()
			wing_mesh.size = Vector3(0.38, 0.018, 0.12)
			wing.mesh = wing_mesh
			wing.name = "WingLeft" if side < 0.0 else "WingRight"
			wing.position = Vector3(side * 0.20, 0.035, 0.015)
			wing.rotation.y = side * 0.12
			var wing_mat := StandardMaterial3D.new()
			wing_mat.albedo_color = Color(0.66, 0.83, 0.84, 0.68)
			wing_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
			wing_mat.roughness = 0.28
			wing.material_override = wing_mat
			insect.add_child(wing)
		var home := Vector3(float(data["x"]), _terrain_height(float(data["x"]), float(data["z"])) + float(data["y"]), float(data["z"]))
		insect.position = home
		insect.set_meta("home_position", home)
		insect.set_meta("motion_rate", 0.72 + float(i) * 0.13)
		insect.set_meta("creature_id", "pond_dragonfly_%02d" % i)
		insect.set_meta("display_name", "Libélula de Cristal" if i == 0 else "Libélula de Laguna")
		world_root.add_child(insect)
		dragonfly_nodes.append(insect)

	# Water striders skim the surface on six fine, animated legs.
	for i in range(3):
		var skater := Node3D.new()
		skater.name = "PondWaterSkater_%02d" % i
		var body := MeshInstance3D.new()
		var body_mesh := SphereMesh.new()
		body_mesh.radius = 0.085
		body_mesh.height = 0.10
		body.mesh = body_mesh
		body.scale = Vector3(1.55, 0.52, 0.72)
		body.material_override = _material(Color(0.20, 0.29, 0.25))
		skater.add_child(body)
		var highlight := MeshInstance3D.new()
		var highlight_mesh := SphereMesh.new()
		highlight_mesh.radius = 0.035
		highlight.mesh = highlight_mesh
		highlight.position = Vector3(0.055, 0.045, 0.0)
		highlight.material_override = _material(Color(0.65, 0.75, 0.57))
		skater.add_child(highlight)
		for leg_index in range(6):
			var leg := MeshInstance3D.new()
			var leg_mesh := CylinderMesh.new()
			leg_mesh.top_radius = 0.009
			leg_mesh.bottom_radius = 0.014
			leg_mesh.height = 0.42 if leg_index < 4 else 0.30
			leg.mesh = leg_mesh
			leg.name = "Leg%d" % leg_index
			var side := -1.0 if leg_index % 2 == 0 else 1.0
			var row := float(leg_index / 2) - 1.0
			leg.position = Vector3(side * 0.19, -0.015, row * 0.13)
			leg.rotation.z = side * 0.95
			leg.material_override = _material(Color(0.16, 0.22, 0.20))
			skater.add_child(leg)
		var sx := 8.2 + float(i) * 1.25
		var sz := 4.5 + float(i % 2) * 0.8
		var water_y := _terrain_height(10.0, 5.0) + 0.16
		skater.position = Vector3(sx, water_y, sz)
		skater.set_meta("home_position", Vector3(sx, water_y, sz))
		skater.set_meta("water_y", water_y)
		skater.set_meta("motion_rate", 0.52 + float(i) * 0.09)
		skater.set_meta("creature_id", "water_skater_%02d" % i)
		skater.set_meta("display_name", "Patinador de Agua")
		world_root.add_child(skater)
		water_skater_nodes.append(skater)

	# Three shoreline frogs with distinct markings and gentle idle motion.
	var frog_data := [
		{"x": 6.4, "z": 6.8, "color": Color(0.35, 0.58, 0.31), "belly": Color(0.76, 0.70, 0.47), "heading": -0.7},
		{"x": 13.1, "z": 3.6, "color": Color(0.48, 0.52, 0.28), "belly": Color(0.72, 0.68, 0.43), "heading": 2.2},
		{"x": 11.7, "z": 7.8, "color": Color(0.30, 0.48, 0.42), "belly": Color(0.68, 0.72, 0.57), "heading": 0.4}
	]
	for i in range(frog_data.size()):
		var data: Dictionary = frog_data[i]
		var frog := Node3D.new()
		frog.name = "PondFrog_%02d" % i
		var skin := _material(data["color"])
		var belly_mat := _material(data["belly"])
		var dark := _material(data["color"].darkened(0.42))
		var body := MeshInstance3D.new()
		var body_mesh := SphereMesh.new()
		body_mesh.radius = 0.22
		body_mesh.height = 0.30
		body.mesh = body_mesh
		body.scale = Vector3(1.15, 0.78, 1.30)
		body.position.y = 0.18
		body.material_override = skin
		frog.add_child(body)
		var belly := MeshInstance3D.new()
		var belly_mesh := SphereMesh.new()
		belly_mesh.radius = 0.16
		belly.mesh = belly_mesh
		belly.scale = Vector3(1.0, 0.52, 1.15)
		belly.position = Vector3(0.0, 0.095, 0.035)
		belly.material_override = belly_mat
		frog.add_child(belly)
		var head := MeshInstance3D.new()
		var head_mesh := SphereMesh.new()
		head_mesh.radius = 0.17
		head_mesh.height = 0.22
		head.mesh = head_mesh
		head.name = "Head"
		head.position = Vector3(0.0, 0.27, 0.22)
		head.material_override = skin
		frog.add_child(head)
		for side in [-1.0, 1.0]:
			var eye := MeshInstance3D.new()
			var eye_mesh := SphereMesh.new()
			eye_mesh.radius = 0.065
			eye.mesh = eye_mesh
			eye.position = Vector3(side * 0.12, 0.39, 0.31)
			eye.material_override = belly_mat
			frog.add_child(eye)
			var pupil := MeshInstance3D.new()
			var pupil_mesh := SphereMesh.new()
			pupil_mesh.radius = 0.025
			pupil.mesh = pupil_mesh
			pupil.position = Vector3(side * 0.12, 0.40, 0.36)
			pupil.material_override = dark
			frog.add_child(pupil)
		for leg_index in range(4):
			var leg := MeshInstance3D.new()
			var leg_mesh := CapsuleMesh.new()
			leg_mesh.radius = 0.055
			leg_mesh.height = 0.23
			leg.mesh = leg_mesh
			leg.name = "Leg%d" % leg_index
			var side := -1.0 if leg_index % 2 == 0 else 1.0
			var front := 1.0 if leg_index < 2 else -1.0
			leg.position = Vector3(side * 0.19, 0.10, front * 0.12)
			leg.rotation.x = front * 0.32
			leg.material_override = skin
			frog.add_child(leg)
		var fx := float(data["x"])
		var fz := float(data["z"])
		var home := Vector3(fx, _terrain_height(fx, fz) + 0.025, fz)
		frog.position = home
		frog.set_meta("home_position", home)
		frog.set_meta("heading", float(data["heading"]))
		frog.set_meta("motion_rate", 0.42 + float(i) * 0.10)
		frog.set_meta("creature_id", "pond_frog_%02d" % i)
		frog.set_meta("display_name", "Rana de la Laguna")
		world_root.add_child(frog)
		frog_nodes.append(frog)

	# Tadpoles remain below the waterline, in a compact shallow-water group.
	for i in range(5):
		var tadpole := Node3D.new()
		tadpole.name = "PondTadpole_%02d" % i
		var body := MeshInstance3D.new()
		var body_mesh := SphereMesh.new()
		body_mesh.radius = 0.075
		body_mesh.height = 0.12
		body.mesh = body_mesh
		body.scale = Vector3(1.0, 0.75, 1.35)
		body.material_override = _material(Color(0.31 + float(i) * 0.025, 0.39, 0.28))
		tadpole.add_child(body)
		var tail := MeshInstance3D.new()
		var tail_mesh := PrismMesh.new()
		tail_mesh.size = Vector3(0.035, 0.035, 0.24)
		tail.mesh = tail_mesh
		tail.name = "Tail"
		tail.position.z = -0.16
		tail.material_override = _material(Color(0.39, 0.48, 0.32))
		tadpole.add_child(tail)
		var tx := 9.4 + float(i % 3) * 0.42
		var tz := 4.4 + float(i / 3) * 0.48
		var ty := _terrain_height(10.0, 5.0) + 0.08
		var home := Vector3(tx, ty, tz)
		tadpole.position = home
		tadpole.set_meta("home_position", home)
		tadpole.set_meta("swim_rate", 0.65 + float(i) * 0.08)
		world_root.add_child(tadpole)
		tadpole_nodes.append(tadpole)

	# Floating lily pads soften the pond silhouette and frame the wildlife.
	for i in range(6):
		var lily := Node3D.new()
		lily.name = "PondLily_%02d" % i
		var pad := MeshInstance3D.new()
		var pad_mesh := CylinderMesh.new()
		pad_mesh.top_radius = 0.34 + float(i % 3) * 0.035
		pad_mesh.bottom_radius = pad_mesh.top_radius
		pad_mesh.height = 0.035
		pad_mesh.radial_segments = 12
		pad.mesh = pad_mesh
		pad.material_override = _material(Color(0.24 + float(i % 2) * 0.05, 0.48, 0.28))
		lily.add_child(pad)
		var notch := MeshInstance3D.new()
		var notch_mesh := BoxMesh.new()
		notch_mesh.size = Vector3(0.13, 0.045, 0.20)
		notch.mesh = notch_mesh
		notch.position = Vector3(0.0, 0.008, 0.28)
		notch.rotation.x = -0.18
		notch.material_override = _material(Color(0.12, 0.25, 0.16))
		lily.add_child(notch)
		if i % 2 == 0:
			var bloom := MeshInstance3D.new()
			var bloom_mesh := SphereMesh.new()
			bloom_mesh.radius = 0.12
			bloom_mesh.height = 0.10
			bloom.mesh = bloom_mesh
			bloom.name = "Bloom"
			bloom.position.y = 0.075
			bloom.material_override = _material(Color(0.92, 0.79, 0.70) if i == 0 else Color(0.86, 0.73, 0.89))
			lily.add_child(bloom)
		var angle := float(i) * 2.399
		var lx := 10.0 + cos(angle) * (1.25 + float(i % 2) * 0.55)
		var lz := 5.0 + sin(angle) * (0.78 + float(i % 3) * 0.18)
		var water_y := _terrain_height(10.0, 5.0) + 0.17
		lily.position = Vector3(lx, water_y, lz)
		lily.rotation.y = angle
		lily.set_meta("water_y", water_y)
		lily.set_meta("display_name", "Nenúfar de la laguna")
		world_root.add_child(lily)
		lily_nodes.append(lily)
