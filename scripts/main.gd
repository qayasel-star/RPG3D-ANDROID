extends Node3D

const PLAYER_SCENE := preload("res://scenes/player.tscn")
const JOYSTICK_SCRIPT := preload("res://scripts/virtual_joystick.gd")

var player: CharacterBody3D

func _ready() -> void:
	_build_environment()
	_build_world()
	_spawn_player()
	_build_hud()

func _build_environment() -> void:
	var world_env := WorldEnvironment.new()
	var environment := Environment.new()
	environment.background_mode = Environment.BG_SKY
	environment.sky = Sky.new()
	environment.sky.sky_material = ProceduralSkyMaterial.new()
	environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	environment.ambient_light_color = Color(0.68, 0.76, 0.86)
	environment.ambient_light_energy = 0.7
	world_env.environment = environment
	add_child(world_env)

	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-48, -32, 0)
	sun.light_energy = 1.25
	sun.shadow_enabled = true
	add_child(sun)

func _build_world() -> void:
	_add_box("Ground", Vector3(0, -0.5, 0), Vector3(42, 1, 42), Color(0.25, 0.43, 0.24), true)
	_add_box("NorthBoundary", Vector3(0, 1.5, -21), Vector3(42, 3, 0.5), Color(0.2, 0.3, 0.2), true)
	_add_box("SouthBoundary", Vector3(0, 1.5, 21), Vector3(42, 3, 0.5), Color(0.2, 0.3, 0.2), true)
	_add_box("EastBoundary", Vector3(21, 1.5, 0), Vector3(0.5, 3, 42), Color(0.2, 0.3, 0.2), true)
	_add_box("WestBoundary", Vector3(-21, 1.5, 0), Vector3(0.5, 3, 42), Color(0.2, 0.3, 0.2), true)

	_add_box("Pond", Vector3(8, -0.12, 5), Vector3(7, 0.18, 5), Color(0.12, 0.48, 0.66), false)
	for i in range(18):
		var angle := float(i) * 2.399
		var distance := 7.0 + float(i % 4) * 2.2
		var x := cos(angle) * distance
		var z := sin(angle) * distance
		if Vector2(x, z).distance_to(Vector2(8, 5)) > 4.8:
			_add_tree(Vector3(x, 0, z))
	for i in range(12):
		var x := float((i * 13) % 31) - 15.0
		var z := float((i * 9) % 29) - 14.0
		if Vector2(x, z).distance_to(Vector2.ZERO) > 4.0:
			_add_rock(Vector3(x, 0, z))

func _add_box(label: String, pos: Vector3, dimensions: Vector3, color: Color, solid: bool) -> void:
	var body := StaticBody3D.new() if solid else Node3D.new()
	body.name = label
	body.position = pos
	add_child(body)
	var mesh_instance := MeshInstance3D.new()
	var mesh := BoxMesh.new()
	mesh.size = dimensions
	mesh_instance.mesh = mesh
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	if label == "Pond":
		material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		material.roughness = 0.22
	mesh_instance.material_override = material
	body.add_child(mesh_instance)
	if solid:
		var collision := CollisionShape3D.new()
		var shape := BoxShape3D.new()
		shape.size = dimensions
		collision.shape = shape
		body.add_child(collision)

func _add_tree(pos: Vector3) -> void:
	var tree := Node3D.new()
	tree.position = pos
	add_child(tree)
	var trunk := MeshInstance3D.new()
	var trunk_mesh := CylinderMesh.new()
	trunk_mesh.top_radius = 0.18
	trunk_mesh.bottom_radius = 0.28
	trunk_mesh.height = 1.8
	trunk.mesh = trunk_mesh
	trunk.position.y = 0.9
	var bark := StandardMaterial3D.new()
	bark.albedo_color = Color(0.29, 0.18, 0.1)
	trunk.material_override = bark
	tree.add_child(trunk)
	var crown := MeshInstance3D.new()
	var crown_mesh := SphereMesh.new()
	crown_mesh.radius = 1.05
	crown_mesh.height = 2.0
	crown.mesh = crown_mesh
	crown.position.y = 2.35
	var leaves := StandardMaterial3D.new()
	leaves.albedo_color = Color(0.13, 0.34 + float(randi() % 12) / 100.0, 0.18)
	crown.material_override = leaves
	tree.add_child(crown)

func _add_rock(pos: Vector3) -> void:
	var rock := MeshInstance3D.new()
	var mesh := SphereMesh.new()
	mesh.radius = 0.65
	mesh.height = 0.9
	rock.mesh = mesh
	rock.position = pos + Vector3(0, 0.35, 0)
	rock.scale = Vector3(1.2, 0.7, 0.9)
	var material := StandardMaterial3D.new()
	material.albedo_color = Color(0.36, 0.38, 0.37)
	rock.material_override = material
	add_child(rock)

func _spawn_player() -> void:
	player = PLAYER_SCENE.instantiate()
	player.position = Vector3(0, 0.2, 0)
	add_child(player)

func _build_hud() -> void:
	var layer := CanvasLayer.new()
	add_child(layer)
	var joystick := Control.new()
	joystick.set_script(JOYSTICK_SCRIPT)
	joystick.name = "VirtualJoystick"
	joystick.anchor_left = 0.0
	joystick.anchor_top = 1.0
	joystick.anchor_right = 0.0
	joystick.anchor_bottom = 1.0
	joystick.offset_left = 24
	joystick.offset_top = -184
	joystick.offset_right = 184
	joystick.offset_bottom = -24
	layer.add_child(joystick)
	joystick.direction_changed.connect(_on_joystick_changed)

	var title := Label.new()
	title.text = "ZONA INICIAL"
	title.position = Vector2(28, 22)
	title.add_theme_font_size_override("font_size", 24)
	title.add_theme_color_override("font_color", Color(1, 1, 1))
	title.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.7))
	title.add_theme_constant_override("shadow_offset_x", 2)
	title.add_theme_constant_override("shadow_offset_y", 2)
	layer.add_child(title)

func _on_joystick_changed(value: Vector2) -> void:
	if is_instance_valid(player):
		player.set_move_input(value)
