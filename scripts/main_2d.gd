extends Node2D

const WORLD_SIZE := Vector2(2200.0, 1500.0)
const PLAYER_SPEED := 245.0
const NPCS := [
	{"name":"Maela","role":"Guardiana","pos":Vector2(1080, 730),"color":Color("#d7a56c")},
	{"name":"Taren","role":"Cartógrafo","pos":Vector2(1190, 690),"color":Color("#6b9bb8")},
	{"name":"Iria","role":"Herborista","pos":Vector2(1000, 820),"color":Color("#9dbb78")},
	{"name":"Eldo","role":"Artesano","pos":Vector2(1260, 820),"color":Color("#bc8057")},
	{"name":"Nima","role":"Vecina","pos":Vector2(930, 900),"color":Color("#c78ca9")},
	{"name":"Borin","role":"Granjero","pos":Vector2(1400, 900),"color":Color("#d2b36e")},
	{"name":"Sella","role":"Comerciante","pos":Vector2(1320, 700),"color":Color("#b68ed0")},
	{"name":"Oren","role":"Aprendiz de guardia","pos":Vector2(880, 720),"color":Color("#7e9cba")}
]
const RESOURCES := [
	{"name":"Hierba luminosa","pos":Vector2(620, 610),"color":Color("#9cda77"),"count":2},
	{"name":"Cristal verde","pos":Vector2(1650, 500),"color":Color("#70e0c0"),"count":1},
	{"name":"Setas azules","pos":Vector2(520, 1120),"color":Color("#9c91e8"),"count":3},
	{"name":"Mineral de cobre","pos":Vector2(1800, 1050),"color":Color("#d99b65"),"count":1}
]
var player_pos := Vector2(1080, 1030)
var player_facing := Vector2.DOWN
var joystick_vector := Vector2.ZERO
var camera_offset := Vector2.ZERO
var inventory: Dictionary = {}
var collected := {}
var dialogue_text := "El Valle Esmeralda guarda secretos antiguos."
var dialogue_name := "Maela"
var dialogue_timer := 4.0
var quest_progress := 0
var quest_reward_claimed := false
var visited_npcs: Dictionary = {}
var world_time := 0.0
var action_button: Button
var dialogue_label: Label
var quest_label: Label
var inventory_label: Label
var joystick: TopDownJoystick
var interact_button: Button
var nearby_label: Label
var health_label: Label
var player_health := 100
var attack_cooldown := 0.0
var attack_effect_timer := 0.0
var attack_effect_position := Vector2.ZERO
var attack_effect_direction := Vector2.DOWN
var attack_effect_is_magic := false
var attack_effect_target := Vector2.ZERO
var enemy_attack_cooldown := 0.0
var dodge_timer := 0.0
var dodge_cooldown := 0.0
var dodge_direction := Vector2.DOWN
var skill_cooldown := 0.0
var player_invulnerability := 0.0
var skill_effect_timer := 0.0
var skill_effect_position := Vector2.ZERO
var skill_effect_is_magic := false
var player_class := "Paladín"
var player_level := 1
var player_xp := 0
var class_label: Label
var skill_button: Button
var dodge_button: Button
var enemies: Array[Dictionary] = [
	{"name":"Limo errante","pos":Vector2(720, 760),"home":Vector2(720, 760),"hp":3,"max_hp":3,"alive":true,"speed":58.0,"aggro":290.0,"attack_timer":0.0,"attack_cooldown":0.0,"windup":0.42,"hit_timer":0.0},
	{"name":"Limo errante","pos":Vector2(1740, 720),"home":Vector2(1740, 720),"hp":3,"max_hp":3,"alive":true,"speed":64.0,"aggro":310.0,"attack_timer":0.0,"attack_cooldown":0.0,"windup":0.38,"hit_timer":0.0},
	{"name":"Limo sombrío","pos":Vector2(570, 1260),"home":Vector2(570, 1260),"hp":4,"max_hp":4,"alive":true,"speed":82.0,"aggro":390.0,"attack_timer":0.0,"attack_cooldown":0.0,"windup":0.58,"hit_timer":0.0}
]
var obstacles: Array[Rect2] = []
var player_sprite: AnimatedSprite2D
var actor_layer: Node2D
var npc_visuals: Array[Node2D] = []
var enemy_visuals: Array[Node2D] = []
var save_timer := 0.0
const SAVE_PATH := "user://aevarin_save.cfg"

func _ready() -> void:
	_setup_obstacles()
	_load_game()
	_setup_actor_layer()
	_setup_player_sprite()
	_setup_actor_visuals()
	_build_interface()
	_update_class_label()
	health_label.text = "VIDA  %d/100" % player_health
	quest_label.text = "✦  Greenhollow  ·  %d/%d habitantes%s" % [quest_progress, NPCS.size(), "  ·  COMPLETADA" if quest_reward_claimed else ""]
	var saved_item_total := 0
	for saved_count in inventory.values():
		saved_item_total += int(saved_count)
	inventory_label.text = "MOCHILA  %d objetos" % saved_item_total
	print("2D_SCENE_READY player_spawn=%s npc_count=%d resource_count=%d" % [player_pos, NPCS.size(), RESOURCES.size()])
	queue_redraw()

func _setup_obstacles() -> void:
	obstacles = [
		Rect2(850, 610, 180, 100), Rect2(1160, 580, 190, 110),
		Rect2(930, 840, 170, 100), Rect2(1320, 820, 180, 110),
		Rect2(1070, 250, 240, 90)
	]

func _build_interface() -> void:
	var layer := CanvasLayer.new()
	add_child(layer)
	var hud := Control.new()
	hud.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	hud.mouse_filter = Control.MOUSE_FILTER_IGNORE
	layer.add_child(hud)

	var title := Label.new()
	title.text = "VALLE ESMERALDA"
	title.position = Vector2(24, 18)
	title.add_theme_font_size_override("font_size", 23)
	title.add_theme_color_override("font_color", Color("#f7edcf"))
	title.add_theme_color_override("font_shadow_color", Color("#24352b"))
	title.add_theme_constant_override("shadow_offset_x", 2)
	title.add_theme_constant_override("shadow_offset_y", 2)
	hud.add_child(title)

	quest_label = Label.new()
	quest_label.text = "✦  Explora el valle  ·  Habla con sus habitantes"
	quest_label.position = Vector2(26, 52)
	quest_label.add_theme_font_size_override("font_size", 15)
	quest_label.add_theme_color_override("font_color", Color("#dce9c8"))
	hud.add_child(quest_label)

	inventory_label = Label.new()
	health_label = Label.new()
	health_label.text = "VIDA  100/100"
	health_label.position = Vector2(26, 108)
	health_label.add_theme_font_size_override("font_size", 14)
	health_label.add_theme_color_override("font_color", Color("#f2b3a1"))
	hud.add_child(health_label)
	class_label = Label.new()
	class_label.text = "CLASE  PALADÍN  ·  NIVEL 1  ·  EXP 0/30"
	class_label.position = Vector2(26, 132)
	class_label.add_theme_font_size_override("font_size", 13)
	class_label.add_theme_color_override("font_color", Color("#d8e8f4"))
	hud.add_child(class_label)
	var class_button := Button.new()
	class_button.text = "CAMBIAR CLASE"
	class_button.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	class_button.position = Vector2(-180, 20)
	class_button.size = Vector2(154, 48)
	class_button.add_theme_font_size_override("font_size", 13)
	class_button.add_theme_stylebox_override("normal", _button_style(Color("#4e607d")))
	class_button.pressed.connect(_switch_class)
	hud.add_child(class_button)
	inventory_label.text = "MOCHILA  0 objetos"
	inventory_label.position = Vector2(26, 82)
	inventory_label.add_theme_font_size_override("font_size", 14)
	inventory_label.add_theme_color_override("font_color", Color("#f5dfae"))
	hud.add_child(inventory_label)

	var joystick_panel := TopDownJoystick.new()
	joystick_panel.position = Vector2(26, -190)
	joystick_panel.size = Vector2(164, 164)
	joystick_panel.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
	joystick_panel.custom_minimum_size = Vector2(164, 164)
	joystick_panel.mouse_filter = Control.MOUSE_FILTER_STOP
	joystick_panel.direction_changed.connect(_on_joystick_changed)
	hud.add_child(joystick_panel)
	joystick = joystick_panel

	interact_button = Button.new()
	interact_button.text = "INTERACTUAR"
	interact_button.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	interact_button.position = Vector2(-190, -104)
	interact_button.size = Vector2(164, 64)
	interact_button.add_theme_font_size_override("font_size", 16)
	interact_button.add_theme_color_override("font_color", Color("#fff5d8"))
	interact_button.add_theme_stylebox_override("normal", _button_style(Color("#426e56")))
	interact_button.add_theme_stylebox_override("pressed", _button_style(Color("#2d503f")))
	interact_button.pressed.connect(_interact)
	hud.add_child(interact_button)
	var attack_button := Button.new()
	attack_button.text = "ATACAR"
	attack_button.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	attack_button.position = Vector2(-190, -250)
	attack_button.size = Vector2(164, 58)
	attack_button.add_theme_font_size_override("font_size", 16)
	attack_button.add_theme_stylebox_override("normal", _button_style(Color("#914b43")))
	attack_button.pressed.connect(_attack)
	hud.add_child(attack_button)

	skill_button = Button.new()
	skill_button.text = "HABILIDAD"
	skill_button.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	skill_button.position = Vector2(-190, -390)
	skill_button.size = Vector2(164, 54)
	skill_button.add_theme_font_size_override("font_size", 15)
	skill_button.add_theme_stylebox_override("normal", _button_style(Color("#765c91")))
	skill_button.pressed.connect(_use_class_skill)
	hud.add_child(skill_button)

	dodge_button = Button.new()
	dodge_button.text = "ESQUIVAR"
	dodge_button.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	dodge_button.position = Vector2(-190, -320)
	dodge_button.size = Vector2(164, 54)
	dodge_button.add_theme_font_size_override("font_size", 15)
	dodge_button.add_theme_stylebox_override("normal", _button_style(Color("#456b83")))
	dodge_button.pressed.connect(_dodge)
	hud.add_child(dodge_button)

	var journal := Button.new()
	journal.text = "DIARIO"
	journal.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	journal.position = Vector2(-190, -180)
	journal.size = Vector2(164, 54)
	journal.add_theme_font_size_override("font_size", 14)
	journal.add_theme_stylebox_override("normal", _button_style(Color("#725c43")))
	journal.pressed.connect(_show_journal)
	hud.add_child(journal)

	var message_panel := Panel.new()
	message_panel.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	message_panel.position = Vector2(-260, -104)
	message_panel.size = Vector2(520, 76)
	var panel_style := StyleBoxFlat.new()
	panel_style.bg_color = Color(0.10, 0.16, 0.13, 0.92)
	panel_style.border_color = Color("#c5aa75")
	panel_style.set_border_width_all(2)
	panel_style.set_corner_radius_all(12)
	message_panel.add_theme_stylebox_override("panel", panel_style)
	hud.add_child(message_panel)
	dialogue_label = Label.new()
	dialogue_label.position = Vector2(14, 10)
	dialogue_label.size = Vector2(492, 56)
	dialogue_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	dialogue_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	dialogue_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	dialogue_label.add_theme_font_size_override("font_size", 15)
	dialogue_label.add_theme_color_override("font_color", Color("#f6edda"))
	dialogue_label.text = "Bienvenido al Valle Esmeralda. Acércate a alguien y pulsa INTERACTUAR."
	message_panel.add_child(dialogue_label)

func _button_style(color: Color) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = color
	style.border_color = Color("#d9c18f")
	style.set_border_width_all(2)
	style.set_corner_radius_all(14)
	style.content_margin_left = 10
	style.content_margin_right = 10
	return style

func _on_joystick_changed(value: Vector2) -> void:
	joystick_vector = value

func _process(delta: float) -> void:
	world_time += delta
	save_timer += delta
	if save_timer >= 10.0:
		_save_game()
		save_timer = 0.0
	attack_cooldown = maxf(0.0, attack_cooldown - delta)
	attack_effect_timer = maxf(0.0, attack_effect_timer - delta)
	enemy_attack_cooldown = maxf(0.0, enemy_attack_cooldown - delta)
	dodge_cooldown = maxf(0.0, dodge_cooldown - delta)
	skill_cooldown = maxf(0.0, skill_cooldown - delta)
	player_invulnerability = maxf(0.0, player_invulnerability - delta)
	skill_effect_timer = maxf(0.0, skill_effect_timer - delta)
	if is_instance_valid(skill_button):
		skill_button.text = "HABILIDAD" if skill_cooldown <= 0.0 else "HABILIDAD %.0fs" % ceilf(skill_cooldown)
	if is_instance_valid(dodge_button):
		dodge_button.text = "ESQUIVAR" if dodge_cooldown <= 0.0 else "ESQUIVAR %.0fs" % ceilf(dodge_cooldown)
	_update_enemies(delta)
	_sync_actor_visuals()
	var input_dir := joystick_vector
	input_dir.x += float(Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT)) - float(Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT))
	input_dir.y += float(Input.is_key_pressed(KEY_S) or Input.is_key_pressed(KEY_DOWN)) - float(Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_UP))
	input_dir = input_dir.limit_length(1.0)
	var move_dir := input_dir.normalized()
	if dodge_timer > 0.0:
		move_dir = dodge_direction
	if move_dir.length_squared() > 0.01:
		player_facing = move_dir
		_update_player_animation(true)
		var move_speed := 760.0 if dodge_timer > 0.0 else PLAYER_SPEED
		var next_pos := player_pos + move_dir * move_speed * delta
		next_pos.x = clampf(next_pos.x, 36, WORLD_SIZE.x - 36)
		next_pos.y = clampf(next_pos.y, 36, WORLD_SIZE.y - 36)
		if not _blocked(next_pos):
			player_pos = next_pos
		else:
			# Permite deslizarse junto a paredes y esquinas en lugar de bloquear todo el movimiento.
			var slide_x := Vector2(next_pos.x, player_pos.y)
			var slide_y := Vector2(player_pos.x, next_pos.y)
			if not _blocked(slide_x):
				player_pos.x = slide_x.x
			if not _blocked(slide_y):
				player_pos.y = slide_y.y
	else:
		_update_player_animation(false)
	var viewport_size := get_viewport_rect().size
	camera_offset = player_pos - viewport_size * 0.5
	# Evita límites negativos cuando la ventana de prueba es mayor que el mapa.
	var camera_max := Vector2(
		maxf(0.0, WORLD_SIZE.x - viewport_size.x),
		maxf(0.0, WORLD_SIZE.y - viewport_size.y)
	)
	camera_offset.x = clampf(camera_offset.x, 0.0, camera_max.x)
	camera_offset.y = clampf(camera_offset.y, 0.0, camera_max.y)
	if is_instance_valid(actor_layer):
		actor_layer.position = -camera_offset
	if is_instance_valid(player_sprite):
		player_sprite.position = player_pos + Vector2(0, 16)
		if dodge_timer > 0.0:
			player_sprite.modulate = Color(0.62, 0.88, 1.0, 0.88)
		elif player_invulnerability > 0.0:
			player_sprite.modulate = Color(1.0, 0.86, 0.48, 0.95)
		else:
			player_sprite.modulate = Color.WHITE
	dodge_timer = maxf(0.0, dodge_timer - delta)
	queue_redraw()
	if dialogue_timer > 0:
		dialogue_timer -= delta

func _blocked(point: Vector2) -> bool:
	for rect in obstacles:
		if rect.grow(20).has_point(point):
			return true
	if point.distance_to(Vector2(460, 430)) < 125:
		return true
	return false

func _draw() -> void:
	draw_set_transform(-camera_offset)
	draw_rect(Rect2(Vector2.ZERO, WORLD_SIZE), Color("#527c4b"))
	_draw_grass()
	_draw_ground_details()
	_draw_lake()
	_draw_lakeside_details()
	_draw_paths()
	_draw_village()
	_draw_village_details()
	_draw_forest()
	_draw_forest_floor()
	_draw_ambient_atmosphere()
	_draw_resources()
	_draw_attack_effect()
	_draw_skill_effect()

func _draw_grass() -> void:
	for y in range(18, 1500, 44):
		for x in range(18, 2200, 44):
			var seed := int(x * 13 + y * 7) % 17
			var color := Color("#638b50") if seed % 3 == 0 else Color("#5b844c")
			draw_circle(Vector2(x + seed, y + (seed % 5) * 2), 2.2, color)
	for i in range(90):
		var x := float((i * 173 + 91) % 2160 + 20)
		var y := float((i * 97 + 137) % 1460 + 20)
		draw_line(Vector2(x, y), Vector2(x + 4, y - 8), Color("#91a96a"), 2)

func _draw_lake() -> void:
	draw_ellipse(Vector2(470, 420), Vector2(190, 126), Color("#345e62"))
	draw_ellipse(Vector2(470, 410), Vector2(178, 112), Color("#4f9290"))
	draw_ellipse(Vector2(455, 392), Vector2(116, 54), Color("#69aaa0"))
	for i in range(13):
		var x := 360.0 + float((i * 47) % 220)
		var y := 380.0 + float((i * 31) % 90)
		draw_arc(Vector2(x, y), 8 + float(i % 4) * 3, 0.1, 2.8, 18, Color(0.76, 0.88, 0.77, 0.28), 2)

func _draw_paths() -> void:
	var path := PackedVector2Array([Vector2(560, 420), Vector2(730, 500), Vector2(850, 690), Vector2(1080, 740), Vector2(1320, 730), Vector2(1510, 890), Vector2(1700, 1110)])
	draw_polyline(path, Color("#9b825c"), 66, true)
	draw_polyline(path, Color("#b69a6c"), 56, true)
	for i in range(32):
		var t := float(i) / 31.0
		var p := Vector2(560, 420).lerp(Vector2(850, 690), t)
		draw_circle(p + Vector2(sin(t * 30) * 12, cos(t * 20) * 8), 2.5, Color("#806c4e"))

func _draw_village() -> void:
	_draw_house(Vector2(940, 640), Vector2(160, 112), Color("#b98c5f"))
	_draw_house(Vector2(1190, 610), Vector2(174, 120), Color("#c49a68"))
	_draw_house(Vector2(1010, 850), Vector2(150, 106), Color("#a97d58"))
	_draw_house(Vector2(1390, 850), Vector2(174, 118), Color("#bd9162"))
	draw_circle(Vector2(1160, 760), 34, Color("#8c795c"))
	draw_circle(Vector2(1160, 760), 27, Color("#6b9c91"))
	draw_arc(Vector2(1160, 760), 34, 0, TAU, 40, Color("#d1bd91"), 5)
	draw_rect(Rect2(1280, 690, 120, 54), Color("#9d6845"))
	draw_colored_polygon(PackedVector2Array([Vector2(1265, 690),Vector2(1340, 645),Vector2(1415, 690)]), Color("#a94f43"))
	draw_rect(Rect2(1265, 739, 150, 8), Color("#d3b17c"))

func _draw_house(pos: Vector2, size: Vector2, wall: Color) -> void:
	draw_rect(Rect2(pos + Vector2(0, 22), size), Color("#594936"))
	draw_rect(Rect2(pos + Vector2(7, 29), size - Vector2(14, 7)), wall)
	draw_rect(Rect2(pos + Vector2(10, 34), Vector2(size.x - 20, 5)), wall.darkened(0.12))
	draw_colored_polygon(PackedVector2Array([pos + Vector2(-15, 30), pos + Vector2(size.x * 0.5, -22), pos + Vector2(size.x + 15, 30)]), Color("#69483b"))
	draw_line(pos + Vector2(size.x * 0.5, 0), pos + Vector2(size.x * 0.5, 28), Color("#d2a978"), 4)
	draw_rect(Rect2(pos + Vector2(20, 48), Vector2(24, 22)), Color("#8bc0b4"))
	draw_rect(Rect2(pos + Vector2(size.x - 46, 48), Vector2(24, 22)), Color("#8bc0b4"))
	draw_rect(Rect2(pos + Vector2(size.x * 0.5 - 17, size.y - 34), Vector2(34, 62)), Color("#604332"))
	draw_rect(Rect2(pos + Vector2(size.x * 0.5 - 3, size.y - 32), Vector2(6, 58)), Color("#9b714a"))
	draw_circle(pos + Vector2(size.x * 0.5 + 9, size.y - 5), 2.5, Color("#e8c77d"))
	draw_line(pos + Vector2(24, 49), pos + Vector2(44, 49), Color("#d5c39b"), 3)
	draw_line(pos + Vector2(size.x - 46, 49), pos + Vector2(size.x - 22, 49), Color("#d5c39b"), 3)
	for plank in range(1, 5):
		var roof_y := 5.0 + float(plank) * 5.0
		draw_line(pos + Vector2(12 + plank * 2, roof_y), pos + Vector2(size.x - 12 - plank * 2, roof_y), Color("#8a5b45"), 2)

func _draw_forest() -> void:
	for i in range(68):
		var x := float((i * 149 + 60) % 2100 + 40)
		var y := float((i * 223 + 80) % 1400 + 40)
		if Rect2(780, 550, 760, 500).has_point(Vector2(x,y)) or Vector2(x,y).distance_to(Vector2(470,420)) < 230:
			continue
		_draw_tree(Vector2(x,y), 0.72 + float(i % 5) * 0.12)

func _draw_tree(pos: Vector2, scale: float) -> void:
	draw_ellipse(pos + Vector2(7, 19) * scale, Vector2(27, 12) * scale, Color(0.16, 0.23, 0.15, 0.35))
	draw_rect(Rect2(pos + Vector2(-6, -4) * scale, Vector2(12, 34) * scale), Color("#76543a"))
	draw_circle(pos + Vector2(0, -16) * scale, 27 * scale, Color("#34583b"))
	draw_circle(pos + Vector2(-15, -27) * scale, 19 * scale, Color("#4f7848"))
	draw_circle(pos + Vector2(15, -30) * scale, 20 * scale, Color("#62884e"))
	draw_circle(pos + Vector2(-3, -40) * scale, 15 * scale, Color("#78985a"))


func _draw_ground_details() -> void:
	# Manchas suaves de hierba y pequeñas flores; patrón determinista para evitar ruido aleatorio.
	for i in range(54):
		var x := float((i * 137 + 83) % 2140 + 30)
		var y := float((i * 211 + 47) % 1440 + 30)
		if Rect2(780, 550, 760, 500).has_point(Vector2(x, y)):
			continue
		var patch := Vector2(x, y)
		draw_ellipse(patch, Vector2(13 + float(i % 4) * 3, 5 + float(i % 3)), Color(0.24, 0.34, 0.18, 0.16))
		if i % 3 == 0:
			_draw_flower(patch + Vector2(4, -2), 0.65 + float(i % 2) * 0.15, Color("#e8d99a") if i % 2 == 0 else Color("#d8a8c2"))

func _draw_flower(pos: Vector2, scale: float, petal: Color) -> void:
	draw_line(pos + Vector2(0, 5) * scale, pos + Vector2(0, -5) * scale, Color("#557d49"), 2.0 * scale)
	for j in range(5):
		var angle := TAU * float(j) / 5.0
		draw_circle(pos + Vector2(cos(angle), sin(angle)) * 4.0 * scale, 2.8 * scale, petal)
	draw_circle(pos, 2.0 * scale, Color("#e8bd62"))

func _draw_lakeside_details() -> void:
	for i in range(18):
		var angle := -0.65 + float(i) * 0.075
		var p := Vector2(470 + cos(angle) * 193, 420 + sin(angle) * 124)
		draw_line(p, p + Vector2(sin(angle) * 7, -17 - float(i % 4) * 3), Color("#78965d"), 3)
		draw_line(p + Vector2(sin(angle) * 7, -17 - float(i % 4) * 3), p + Vector2(sin(angle) * 7 + 7, -13 - float(i % 4) * 3), Color("#9aab6c"), 2)
	for i in range(8):
		var p := Vector2(360 + float((i * 53) % 190), 405 + float((i * 29) % 82))
		var shimmer := 0.45 + 0.25 * sin(world_time * 1.7 + float(i))
		draw_line(p, p + Vector2(10 + float(i % 3) * 4, 0), Color(0.82, 0.94, 0.84, shimmer), 2)

func _draw_village_details() -> void:
	# Huerto, leña, macetas, faroles y mobiliario para dar escala y vida al asentamiento.
	draw_rect(Rect2(1460, 790, 86, 58), Color("#71553a"))
	draw_rect(Rect2(1465, 795, 76, 48), Color("#765d3c"))
	for row in range(3):
		for col in range(5):
			var p := Vector2(1474 + col * 14, 804 + row * 13)
			draw_line(p, p + Vector2(0, -8), Color("#557d45"), 3)
			draw_ellipse(p + Vector2(0, -8), Vector2(5, 2.5), Color("#91a85b"))
	for i in range(4):
		var p := Vector2(900 + i * 12, 930)
		draw_line(p, p + Vector2(26, 0), Color("#8c6845"), 5)
		draw_circle(p + Vector2(2, 0), 3, Color("#d0a875"))
	for p in [Vector2(910, 760), Vector2(1510, 720), Vector2(1080, 940)]:
		draw_ellipse(p + Vector2(0, 5), Vector2(10, 4), Color(0.08, 0.12, 0.08, 0.3))
		draw_rect(Rect2(p + Vector2(-3, -12), Vector2(6, 17)), Color("#71533a"))
		draw_circle(p + Vector2(0, -15), 8, Color("#e8c77d"))
		draw_circle(p + Vector2(0, -15), 4, Color("#fff0bd"))
	_draw_flower(Vector2(970, 925), 1.0, Color("#d9a9c2"))
	_draw_flower(Vector2(1550, 860), 0.9, Color("#e6d79b"))
	# Señal de entrada de Greenhollow.
	draw_rect(Rect2(815, 675, 7, 62), Color("#76543a"))
	draw_rect(Rect2(822, 680, 68, 27), Color("#8d6848"))
	draw_string(ThemeDB.fallback_font, Vector2(827, 699), "GREENHOLLOW", HORIZONTAL_ALIGNMENT_LEFT, 62, 8, Color("#f4e5bd"))

func _draw_forest_floor() -> void:
	for i in range(38):
		var x := float((i * 181 + 121) % 2100 + 40)
		var y := float((i * 113 + 331) % 1400 + 40)
		if Rect2(780, 550, 760, 500).has_point(Vector2(x, y)) or Vector2(x, y).distance_to(Vector2(470, 420)) < 235:
			continue
		var p := Vector2(x, y)
		draw_ellipse(p + Vector2(0, 5), Vector2(12, 5), Color(0.17, 0.23, 0.13, 0.28))
		if i % 2 == 0:
			draw_circle(p + Vector2(-4, 0), 5, Color("#6d8c50"))
			draw_circle(p + Vector2(3, -2), 4, Color("#87a65c"))
		else:
			draw_circle(p, 4, Color("#9a805a"))
			draw_circle(p + Vector2(6, 2), 3, Color("#b39a70"))

func _draw_ambient_atmosphere() -> void:
	# Bruma suave, luciérnagas y motas de luz para dar profundidad sin cargar el móvil.
	for i in range(22):
		var phase := world_time * (0.42 + float(i % 4) * 0.09) + float(i) * 2.17
		var x := 470.0 + cos(phase * 0.73) * (115.0 + float(i % 5) * 17.0)
		var y := 420.0 + sin(phase) * (68.0 + float(i % 3) * 13.0)
		var glow := 0.24 + 0.22 * (0.5 + 0.5 * sin(phase * 1.8))
		draw_circle(Vector2(x, y), 5.0 + float(i % 3), Color(0.64, 0.91, 0.68, glow * 0.16))
		draw_circle(Vector2(x, y), 1.4 + float(i % 2) * 0.5, Color(0.86, 1.0, 0.72, glow))
	# Luces cálidas en los faroles de la aldea.
	for p in [Vector2(910, 745), Vector2(1510, 705), Vector2(1080, 925)]:
		var pulse := 0.82 + 0.18 * sin(world_time * 2.2 + p.x)
		draw_circle(p + Vector2(0, -15), 24.0 * pulse, Color(1.0, 0.72, 0.32, 0.055))
		draw_circle(p + Vector2(0, -15), 12.0 * pulse, Color(1.0, 0.83, 0.48, 0.09))
	# Pequeñas hojas arrastradas por el viento en los bordes del bosque.
	for i in range(14):
		var travel := fposmod(world_time * (24.0 + float(i % 4) * 7.0) + float(i) * 137.0, 620.0)
		var p := Vector2(170.0 + travel, 210.0 + float((i * 83) % 980) + sin(world_time + float(i)) * 8.0)
		if Rect2(780, 550, 760, 500).has_point(p):
			continue
		var leaf_color := Color("#a6b96b") if i % 2 == 0 else Color("#c2a56b")
		draw_line(p, p + Vector2(5, -3), Color(leaf_color.r, leaf_color.g, leaf_color.b, 0.72), 2.0)

func _draw_resources() -> void:
	for i in range(RESOURCES.size()):
		if collected.has(i):
			continue
		var item: Dictionary = RESOURCES[i]
		var p: Vector2 = item.pos
		draw_circle(p + Vector2(0, 8), 15, Color(0.1, 0.14, 0.1, 0.3))
		draw_colored_polygon(PackedVector2Array([p + Vector2(-12, 8), p + Vector2(-7, -10), p + Vector2(0, -19), p + Vector2(10, -7), p + Vector2(12, 8)]), item.color)
		draw_line(p + Vector2(0, -14), p + Vector2(0, 4), Color(1,1,1,0.5), 2)

func _update_enemies(delta: float) -> void:
	for i in range(enemies.size()):
		var enemy: Dictionary = enemies[i]
		if not bool(enemy.alive):
			continue
		enemy.attack_cooldown = maxf(0.0, float(enemy.attack_cooldown) - delta)
		enemy.hit_timer = maxf(0.0, float(enemy.hit_timer) - delta)
		var was_winding := float(enemy.attack_timer) > 0.0
		enemy.attack_timer = maxf(0.0, float(enemy.attack_timer) - delta)
		var to_player: Vector2 = player_pos - enemy.pos
		var distance := to_player.length()
		var home_distance: float = enemy.pos.distance_to(enemy.home)
		var desired_state := "idle"
		if float(enemy.hit_timer) > 0.0:
			desired_state = "hit"
		if was_winding and float(enemy.attack_timer) <= 0.0:
			if distance <= 72.0 and dodge_timer <= 0.0 and player_invulnerability <= 0.0:
				player_health = maxi(0, player_health - (9 if enemy.name == "Limo sombrío" else 6))
				health_label.text = "VIDA  %d/100" % player_health
				if player_health == 0:
					player_health = 100
					player_pos = Vector2(1080, 1030)
					dialogue_label.text = "Regresaste a Greenhollow y recuperaste fuerzas."
					dialogue_timer = 4.0
				_save_game()
			enemy.attack_cooldown = 1.15 if enemy.name == "Limo sombrío" else 1.35
			desired_state = "recover"
		elif float(enemy.attack_timer) > 0.0:
			desired_state = "windup"
		elif float(enemy.hit_timer) <= 0.0 and distance <= float(enemy.aggro) and home_distance < 430.0:
			if distance > 54.0:
				desired_state = "chase"
				var candidate: Vector2 = enemy.pos + to_player.normalized() * float(enemy.speed) * delta
				if not _blocked(candidate):
					enemy.pos = candidate
			elif float(enemy.attack_cooldown) <= 0.0:
				enemy.attack_timer = float(enemy.windup)
				desired_state = "windup"
		elif float(enemy.hit_timer) <= 0.0 and home_distance > 12.0:
			desired_state = "return"
			var home_direction: Vector2 = enemy.home - enemy.pos
			var return_step: Vector2 = enemy.pos + home_direction.normalized() * float(enemy.speed) * 0.65 * delta
			if not _blocked(return_step):
				enemy.pos = return_step
		if i < enemy_visuals.size():
			enemy_visuals[i].call("set_state", desired_state)


func _dodge() -> void:
	if dodge_cooldown > 0.0:
		return
	# El botón táctil y la tecla Shift respetan también la dirección WASD/flechas.
	var requested_direction := joystick_vector
	requested_direction.x += float(Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT)) - float(Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT))
	requested_direction.y += float(Input.is_key_pressed(KEY_S) or Input.is_key_pressed(KEY_DOWN)) - float(Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_UP))
	requested_direction = requested_direction.limit_length(1.0)
	dodge_direction = requested_direction.normalized() if requested_direction.length_squared() > 0.01 else player_facing.normalized()
	dodge_timer = 0.18
	dodge_cooldown = 1.15
	player_facing = dodge_direction
	_update_player_animation(true)

func _use_class_skill() -> void:
	if skill_cooldown > 0.0:
		return
	if player_class == "Paladín":
		player_health = mini(100, player_health + 22)
		player_invulnerability = 1.1
		skill_effect_is_magic = false
		skill_effect_position = player_pos
		skill_effect_timer = 0.55
		dialogue_label.text = "¡Guardia radiante! Recuperas salud y resistes los golpes."
		skill_cooldown = 12.0
	else:
		skill_effect_is_magic = true
		skill_effect_position = player_pos
		var hit_count := 0
		for i in range(enemies.size()):
			var enemy: Dictionary = enemies[i]
			if not bool(enemy.alive) or player_pos.distance_to(enemy.pos) > 210.0:
				continue
			enemy.hp = int(enemy.hp) - 2
			hit_count += 1
			if int(enemy.hp) <= 0:
				enemy.alive = false
				player_xp += 15
				while player_xp >= 30:
					player_xp -= 30
					player_level += 1
					player_health = mini(100, player_health + 20)
			if i < enemy_visuals.size():
				enemy_visuals[i].call("set_health", maxi(0, int(enemy.hp)), int(enemy.max_hp))
				enemy_visuals[i].visible = bool(enemy.alive)
		_update_class_label()
		dialogue_label.text = "¡Nova arcana! %d criatura(s) alcanzadas." % hit_count
		skill_cooldown = 8.0
		skill_effect_timer = 0.55
	health_label.text = "VIDA  %d/100" % player_health
	dialogue_timer = 4.0
	_save_game()
	queue_redraw()

func _switch_class() -> void:
	player_class = "Mago" if player_class == "Paladín" else "Paladín"
	_update_class_label()
	_save_game()
	dialogue_label.text = "Ahora combates como %s. %s" % [player_class, "Tus golpes son firmes y cercanos." if player_class == "Paladín" else "Tus ataques alcanzan a los enemigos desde lejos."]
	dialogue_timer = 4.0

func _update_class_label() -> void:
	class_label.text = "CLASE  %s  ·  NIVEL %d  ·  EXP %d/30" % [player_class.to_upper(), player_level, player_xp]

func _attack() -> void:
	if attack_cooldown > 0.0:
		return
	var attack_range := 86.0 if player_class == "Paladín" else 190.0
	var attack_damage := 2 if player_class == "Paladín" else 1
	attack_cooldown = 0.52 if player_class == "Paladín" else 0.72
	attack_effect_is_magic = player_class == "Mago"
	attack_effect_direction = player_facing.normalized()
	attack_effect_position = player_pos + attack_effect_direction * (58.0 if not attack_effect_is_magic else 92.0)
	attack_effect_target = attack_effect_position
	attack_effect_timer = 0.24 if not attack_effect_is_magic else 0.38
	var chosen := -1
	var nearest := attack_range
	for i in range(enemies.size()):
		var enemy: Dictionary = enemies[i]
		if not enemy.alive:
			continue
		var offset: Vector2 = enemy.pos - player_pos
		var distance := offset.length()
		if distance >= nearest:
			continue
		var direction_dot := player_facing.normalized().dot(offset.normalized())
		if direction_dot < (0.15 if player_class == "Paladín" else 0.35):
			continue
		nearest = distance
		chosen = i
	if chosen == -1:
		dialogue_label.text = "No hay criaturas frente a ti y al alcance de tu ataque."
		dialogue_timer = 3.0
	else:
		var target: Dictionary = enemies[chosen]
		target.hp = int(target.hp) - attack_damage
		if chosen < enemy_visuals.size():
			enemy_visuals[chosen].call("set_health", maxi(0, int(target.hp)), int(target.max_hp))
			enemy_visuals[chosen].visible = bool(target.alive) and int(target.hp) > 0
		if int(target.hp) <= 0:
			target.alive = false
			if chosen < enemy_visuals.size():
				enemy_visuals[chosen].visible = false
			player_xp += 15
			while player_xp >= 30:
				player_xp -= 30
				player_level += 1
				player_health = mini(100, player_health + 20)
			health_label.text = "VIDA  %d/100" % player_health
			_update_class_label()
			_save_game()
			dialogue_label.text = "¡%s derrotado! +15 EXP. Nivel %d." % [target.name, player_level]
		else:
			var push_direction: Vector2 = (target.pos - player_pos).normalized()
			target.pos += push_direction * (26.0 if player_class == "Paladín" else 12.0)
			target.hit_timer = 0.18
			target.attack_timer = 0.0
			if chosen < enemy_visuals.size():
				enemy_visuals[chosen].call("set_state", "hit")
			dialogue_label.text = "%s: impacto de %d. Resistencia: %d." % [player_class, attack_damage, int(target.hp)]
			dialogue_timer = 3.0
			_save_game()
		if int(target.hp) <= 0:
			dialogue_timer = 4.0
	queue_redraw()

func _draw_enemies() -> void:
	for enemy in enemies:
		if not enemy.alive:
			continue
		var p: Vector2 = enemy.pos
		var wobble := sin(world_time * 5.0 + p.x) * 2.0
		draw_ellipse(p + Vector2(0, 9), Vector2(20, 9), Color(0.08, 0.12, 0.08, 0.35))
		draw_circle(p + Vector2(0, wobble), 17, Color("#426b63") if enemy.name == "Limo errante" else Color("#51435f"))
		draw_circle(p + Vector2(-6, -5 + wobble), 4, Color("#d8f0c8"))
		draw_circle(p + Vector2(6, -5 + wobble), 4, Color("#d8f0c8"))
		draw_line(p + Vector2(-8, 4), p + Vector2(8, 4), Color("#263d38"), 3)
		draw_rect(Rect2(p + Vector2(-17, -28), Vector2(34, 5)), Color("#342d2b"))
		draw_rect(Rect2(p + Vector2(-17, -28), Vector2(34.0 * float(enemy.hp) / float(enemy.max_hp), 5)), Color("#cf6658"))


func _draw_skill_effect() -> void:
	if skill_effect_timer <= 0.0:
		return
	var fade := clampf(skill_effect_timer / 0.55, 0.0, 1.0)
	if skill_effect_is_magic:
		var radius := 35.0 + (1.0 - fade) * 175.0
		draw_circle(skill_effect_position, radius, Color(0.38, 0.68, 1.0, 0.12 * fade))
		draw_arc(skill_effect_position, radius, 0.0, TAU, 48, Color(0.62, 0.84, 1.0, fade), 7.0)
	else:
		draw_arc(player_pos, 48.0 + (1.0 - fade) * 16.0, 0.0, TAU, 36, Color(1.0, 0.84, 0.43, fade), 5.0)

func _draw_attack_effect() -> void:
	if attack_effect_timer <= 0.0:
		return
	var fade := clampf(attack_effect_timer / (0.24 if not attack_effect_is_magic else 0.38), 0.0, 1.0)
	if attack_effect_is_magic:
		var radius := 18.0 + (1.0 - fade) * 24.0
		draw_circle(attack_effect_position, radius, Color(0.35, 0.78, 1.0, 0.16 * fade))
		draw_arc(attack_effect_position, radius, 0.0, TAU, 32, Color(0.62, 0.9, 1.0, fade), 4.0)
		draw_circle(attack_effect_position, 7.0 * fade, Color(0.85, 0.96, 1.0, fade))
		for i in range(6):
			var angle := TAU * float(i) / 6.0 + world_time * 8.0
			var spark := attack_effect_position + Vector2(cos(angle), sin(angle)) * radius
			draw_circle(spark, 3.0 * fade, Color(0.55, 0.85, 1.0, fade))
	else:
		var start := player_pos + attack_effect_direction * 22.0
		var end := player_pos + attack_effect_direction * 82.0
		var side := attack_effect_direction.orthogonal() * 25.0
		draw_line(start - side, end + side, Color(1.0, 0.91, 0.66, 0.9 * fade), 7.0)
		draw_line(start - side * 0.7, end + side * 0.7, Color(1.0, 1.0, 0.92, fade), 2.0)
		draw_arc(player_pos + attack_effect_direction * 48.0, 39.0, attack_effect_direction.angle() - 0.9, attack_effect_direction.angle() + 0.9, 24, Color(1.0, 0.76, 0.42, fade), 3.0)

func _draw_characters() -> void:
	for i in range(NPCS.size()):
		var npc: Dictionary = NPCS[i]
		var p: Vector2 = npc.pos
		var bob := sin(world_time * 2.0 + i) * 2.0
		_draw_person(p + Vector2(0, bob), npc.color, false)
		draw_string(ThemeDB.fallback_font, p + Vector2(-26, -28 + bob), npc.name, HORIZONTAL_ALIGNMENT_CENTER, 72, 13, Color("#fff1d0"))
	for i in range(5):
		var p := Vector2(660 + i * 48, 960 + sin(world_time * 1.7 + i) * 8)
		_draw_person(p, Color("#b6a36c"), true)

func _draw_person(pos: Vector2, tunic: Color, animal: bool) -> void:
	if animal:
		draw_ellipse(pos + Vector2(0, 8), Vector2(17, 8), Color(0.1,0.15,0.1,0.25))
		draw_ellipse(pos, Vector2(15, 10), tunic)
		draw_circle(pos + Vector2(11, -4), 7, tunic.lightened(0.12))
		return
	draw_ellipse(pos + Vector2(0, 13), Vector2(13, 6), Color(0.1,0.15,0.1,0.3))
	draw_rect(Rect2(pos + Vector2(-8, 2), Vector2(7, 13)), Color("#51443a"))
	draw_rect(Rect2(pos + Vector2(1, 2), Vector2(7, 13)), Color("#51443a"))
	draw_circle(pos + Vector2(0, -5), 13, tunic)
	draw_circle(pos + Vector2(0, -18), 8, Color("#d9ad82"))
	draw_arc(pos + Vector2(0, -18), 8, PI, TAU, 18, Color("#594336"), 4)


func _load_game() -> void:
	var config := ConfigFile.new()
	if config.load(SAVE_PATH) != OK:
		return
	player_pos = config.get_value("player", "position", player_pos)
	player_health = int(config.get_value("player", "health", player_health))
	player_class = str(config.get_value("player", "class", player_class))
	player_level = int(config.get_value("player", "level", player_level))
	player_xp = int(config.get_value("player", "xp", player_xp))
	quest_progress = int(config.get_value("quest", "progress", quest_progress))
	quest_reward_claimed = bool(config.get_value("quest", "reward_claimed", false))
	var saved_visits: Variant = config.get_value("quest", "visited_npcs", {})
	if saved_visits is Dictionary:
		visited_npcs = saved_visits
	inventory = config.get_value("inventory", "items", inventory)
	collected = config.get_value("world", "collected", collected)
	var saved_enemies: Variant = config.get_value("world", "enemies", null)
	if saved_enemies is Array and saved_enemies.size() == enemies.size():
		for i in range(enemies.size()):
			if saved_enemies[i] is Dictionary:
				var saved_enemy: Dictionary = saved_enemies[i]
				enemies[i].pos = saved_enemy.get("pos", enemies[i].pos)
				enemies[i].hp = clampi(int(saved_enemy.get("hp", enemies[i].hp)), 0, 4)
				enemies[i].alive = bool(saved_enemy.get("alive", enemies[i].alive)) and int(enemies[i].hp) > 0
	player_pos.x = clampf(player_pos.x, 36.0, WORLD_SIZE.x - 36.0)
	player_pos.y = clampf(player_pos.y, 36.0, WORLD_SIZE.y - 36.0)
	player_health = clampi(player_health, 1, 100)
	player_class = "Mago" if player_class == "Mago" else "Paladín"
	player_level = maxi(1, player_level)
	player_xp = clampi(player_xp, 0, 29)
	var valid_visits: Dictionary = {}
	for npc in NPCS:
		var npc_key := str(npc.name)
		if visited_npcs.has(npc_key) and bool(visited_npcs[npc_key]):
			valid_visits[npc_key] = true
	visited_npcs = valid_visits
	if visited_npcs.is_empty() and quest_progress > 0:
		for i in range(mini(quest_progress, NPCS.size())):
			visited_npcs[str(NPCS[i].name)] = true
	quest_progress = clampi(visited_npcs.size(), 0, NPCS.size())
	# Migra partidas anteriores para que la recompensa no pueda perderse ni duplicarse.
	if quest_progress >= NPCS.size():
		quest_reward_claimed = true

func _save_game() -> void:
	var config := ConfigFile.new()
	config.set_value("player", "position", player_pos)
	config.set_value("player", "health", player_health)
	config.set_value("player", "class", player_class)
	config.set_value("player", "level", player_level)
	config.set_value("player", "xp", player_xp)
	config.set_value("quest", "progress", quest_progress)
	config.set_value("quest", "reward_claimed", quest_reward_claimed)
	config.set_value("quest", "visited_npcs", visited_npcs)
	config.set_value("inventory", "items", inventory)
	config.set_value("world", "collected", collected)
	var enemy_states: Array[Dictionary] = []
	for enemy in enemies:
		enemy_states.append({
			"pos": enemy.pos,
			"hp": int(enemy.hp),
			"alive": bool(enemy.alive)
		})
	config.set_value("world", "enemies", enemy_states)
	var error := config.save(SAVE_PATH)
	if error != OK:
		push_warning("No se pudo guardar la partida: %s" % error_string(error))

func _setup_actor_layer() -> void:
	# Todos los actores comparten una capa Y-sort: el pie/base determina la oclusión.
	actor_layer = Node2D.new()
	actor_layer.name = "YSortedActors"
	actor_layer.y_sort_enabled = true
	actor_layer.z_index = 1
	add_child(actor_layer)

func _setup_actor_visuals() -> void:
	var visual_script := load("res://scripts/actor_visual_2d.gd") as Script
	if visual_script == null:
		push_error("No se pudo cargar actor_visual_2d.gd")
		return
	for npc in NPCS:
		var visual := Node2D.new()
		visual.set_script(visual_script)
		visual.call("configure_npc", str(npc.name), str(npc.role), npc.color)
		visual.position = npc.pos + Vector2(0, 15)
		visual.name = "NPC_" + str(npc.name)
		actor_layer.add_child(visual)
		npc_visuals.append(visual)
	for index in range(enemies.size()):
		var enemy: Dictionary = enemies[index]
		var visual := Node2D.new()
		visual.set_script(visual_script)
		visual.call("configure_enemy", str(enemy.name), int(enemy.hp), int(enemy.max_hp))
		visual.position = enemy.pos + Vector2(0, 17)
		visual.name = "Enemy_%02d" % index
		actor_layer.add_child(visual)
		enemy_visuals.append(visual)

func _sync_actor_visuals() -> void:
	for index in range(mini(npc_visuals.size(), NPCS.size())):
		var npc_visual := npc_visuals[index]
		var npc_data: Dictionary = NPCS[index]
		npc_visual.call("set_quest_available", not visited_npcs.has(str(npc_data.name)))
		npc_visual.call("set_interaction_nearby", player_pos.distance_to(npc_data.pos) < 105.0)
	for index in range(mini(enemy_visuals.size(), enemies.size())):
		var enemy: Dictionary = enemies[index]
		var visual := enemy_visuals[index]
		visual.position = enemy.pos + Vector2(0, 17)
		visual.visible = bool(enemy.alive)
		visual.call("set_health", int(enemy.hp), int(enemy.max_hp))

func _setup_player_sprite() -> void:
	var texture := load("res://assets/sprites/player_adventurer_atlas.png") as Texture2D
	if texture == null:
		push_error("No se pudo cargar el atlas del protagonista.")
		return
	var frames := SpriteFrames.new()
	frames.remove_animation("default")
	var directions := ["down", "left", "right", "up"]
	for row in range(4):
		var walk_name: String = "walk_" + directions[row]
		var idle_name: String = "idle_" + directions[row]
		frames.add_animation(walk_name)
		frames.set_animation_speed(walk_name, 8.0)
		frames.set_animation_loop(walk_name, true)
		frames.add_animation(idle_name)
		frames.set_animation_speed(idle_name, 1.0)
		frames.set_animation_loop(idle_name, true)
		for column in range(4):
			var atlas := AtlasTexture.new()
			atlas.atlas = texture
			atlas.region = Rect2(column * 32, row * 32, 32, 32)
			frames.add_frame(walk_name, atlas)
			if column == 0:
				frames.add_frame(idle_name, atlas)
	player_sprite = AnimatedSprite2D.new()
	player_sprite.name = "PlayerAnimatedSprite"
	player_sprite.sprite_frames = frames
	player_sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	player_sprite.z_index = 0
	actor_layer.add_child(player_sprite)
	player_sprite.position = player_pos + Vector2(0, 16)
	player_sprite.offset = Vector2(0, -16)
	_update_player_animation(false)

func _update_player_animation(moving: bool) -> void:
	if not is_instance_valid(player_sprite):
		return
	var direction := "down"
	if absf(player_facing.x) > absf(player_facing.y):
		direction = "right" if player_facing.x > 0.0 else "left"
	elif player_facing.y < 0.0:
		direction = "up"
	var animation := ("walk_" if moving else "idle_") + direction
	if player_sprite.animation != animation:
		player_sprite.play(animation)


func _interact() -> void:
	var best_npc := -1
	var best_distance := 100000.0
	for i in range(NPCS.size()):
		var p: Vector2 = NPCS[i].pos
		var d := player_pos.distance_to(p)
		if d < best_distance:
			best_distance = d
			best_npc = i
	if best_npc >= 0 and best_distance < 92:
		var npc: Dictionary = NPCS[best_npc]
		dialogue_name = npc.name
		var first_visit := not visited_npcs.has(str(npc.name))
		dialogue_text = _npc_line(npc.name)
		if first_visit:
			visited_npcs[str(npc.name)] = true
			quest_progress = mini(visited_npcs.size(), NPCS.size())
			dialogue_text += "\n\nHas conocido a un nuevo habitante."
			if quest_progress == NPCS.size() and not quest_reward_claimed:
				quest_reward_claimed = true
				player_xp += 30
				while player_xp >= 30:
					player_xp -= 30
					player_level += 1
					player_health = mini(100, player_health + 20)
				_update_class_label()
				dialogue_text += "\n\n¡Misión completada! +30 EXP y una bendición de Greenhollow."
		else:
			dialogue_text += "\n\nYa conoces a este habitante."
		dialogue_label.text = "%s  ·  %s\n%s" % [npc.name, npc.role, dialogue_text]
		health_label.text = "VIDA  %d/100" % player_health
		dialogue_timer = 8.0
		quest_label.text = "✦  Greenhollow  ·  %d/%d habitantes%s" % [quest_progress, NPCS.size(), "  ·  COMPLETADA" if quest_reward_claimed else ""]
		_save_game()
		return
	for i in range(RESOURCES.size()):
		if collected.has(i):
			continue
		var item: Dictionary = RESOURCES[i]
		if player_pos.distance_to(item.pos) < 86:
			collected[i] = true
			inventory[item.name] = int(inventory.get(item.name, 0)) + int(item.count)
			var total := 0
			for value in inventory.values():
				total += int(value)
			inventory_label.text = "MOCHILA  %d objetos" % total
			_save_game()
			dialogue_label.text = "Recolectaste %d: %s." % [item.count, item.name]
			dialogue_timer = 5.0
			queue_redraw()
			return
	dialogue_label.text = "Acércate a un habitante o a un recurso para interactuar."
	dialogue_timer = 3.0

func _npc_line(npc_name: String) -> String:
	match npc_name:
		"Maela": return "El valle parece tranquilo, pero algo antiguo se agita bajo las ruinas."
		"Taren": return "He cartografiado senderos que ayer no existían. La Quietud cambia el paisaje."
		"Iria": return "Estas hierbas brillan cuando los fragmentos del cristal están cerca."
		"Eldo": return "El metal de las ruinas no se parece a nada que haya trabajado."
		"Nima": return "Por las noches, las luciérnagas forman símbolos sobre la laguna."
		"Borin": return "Mis animales evitan el bosque desde que el silencio llegó."
		"Sella": return "Traigo provisiones y escucho rumores de caminos olvidados."
		"Oren": return "Algún día protegeré Greenhollow como Maela."
	return "Me alegra verte, viajero."

func _show_journal() -> void:
	var known_names := PackedStringArray()
	var unknown_names := PackedStringArray()
	for npc in NPCS:
		var npc_name := str(npc.name)
		if visited_npcs.has(npc_name):
			known_names.append(npc_name)
		else:
			unknown_names.append(npc_name)
	var status := "Misión completada · recompensa recibida." if quest_reward_claimed else "Habla con cada habitante para descubrir qué ocurre en el valle."
	var known_text := ", ".join(known_names) if not known_names.is_empty() else "Ninguno todavía"
	var next_text := ", ".join(unknown_names) if not unknown_names.is_empty() else "Todos los habitantes conocidos"
	dialogue_label.text = "DIARIO  ·  GREENHOLLOW  ·  %d/%d\n%s\nConocidos: %s\nPendientes: %s" % [quest_progress, NPCS.size(), status, known_text, next_text]
	dialogue_timer = 9.0

func _unhandled_key_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_E or event.keycode == KEY_ENTER:
			_interact()
		elif event.keycode == KEY_SPACE:
			_attack()
		elif event.keycode == KEY_SHIFT:
			_dodge()
		elif event.keycode == KEY_Q:
			_use_class_skill()

func draw_ellipse(center: Vector2, radius: Vector2, color: Color) -> void:
	var points := PackedVector2Array()
	for i in range(32):
		var angle := TAU * float(i) / 32.0
		points.append(center + Vector2(cos(angle) * radius.x, sin(angle) * radius.y))
	draw_colored_polygon(points, color)
