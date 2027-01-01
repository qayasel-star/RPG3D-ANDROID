extends Node2D
## Renderizado aislado de NPC y criaturas para orden de profundidad por coordenada Y.

enum ActorKind { NPC, ENEMY }

var actor_kind: ActorKind = ActorKind.NPC
var actor_name := ""
var actor_role := ""
var body_color := Color.WHITE
var health := 4
var max_health := 4
var bob_phase := 0.0
var combat_state := "idle"
var quest_available := false
var interaction_nearby := false

func set_state(value: String) -> void:
	if combat_state == value:
		return
	combat_state = value
	queue_redraw()

func configure_npc(display_name: String, role: String, tint: Color) -> void:
	actor_kind = ActorKind.NPC
	actor_name = display_name
	actor_role = role
	body_color = tint
	queue_redraw()

func configure_enemy(display_name: String, current_health: int, health_limit: int) -> void:
	actor_kind = ActorKind.ENEMY
	actor_name = display_name
	health = current_health
	max_health = maxi(1, health_limit)
	body_color = Color("#51435f") if display_name == "Limo sombrío" else Color("#426b63")
	queue_redraw()

func set_quest_available(value: bool) -> void:
	if quest_available == value:
		return
	quest_available = value
	queue_redraw()

func set_interaction_nearby(value: bool) -> void:
	if interaction_nearby == value:
		return
	interaction_nearby = value
	queue_redraw()

func set_health(value: int, limit: int) -> void:
	health = value
	max_health = maxi(1, limit)
	queue_redraw()

func _process(delta: float) -> void:
	bob_phase += delta
	queue_redraw()

func _draw() -> void:
	if actor_kind == ActorKind.NPC:
		_draw_npc()
	else:
		_draw_enemy()

func _draw_npc() -> void:
	var bob := sin(bob_phase * 2.0) * 1.5
	draw_set_transform(Vector2(0, -15.0 + bob))
	if interaction_nearby:
		draw_arc(Vector2(0, 5), 20.0, 0.0, TAU, 32, Color(0.95, 0.84, 0.53, 0.8), 2.0)
	draw_ellipse_shadow(Vector2(0, 13), Vector2(13, 6))
	# Piernas, botas y túnica con ribete para evitar la silueta de maniquí plano.
	draw_rect(Rect2(Vector2(-8, 3), Vector2(7, 13)), Color("#51443a"))
	draw_rect(Rect2(Vector2(1, 3), Vector2(7, 13)), Color("#51443a"))
	draw_rect(Rect2(Vector2(-10, -1), Vector2(20, 13)), body_color.darkened(0.12))
	draw_rect(Rect2(Vector2(-9, 9), Vector2(18, 2)), Color("#d6bd83"))
	draw_rect(Rect2(Vector2(-3, 2), Vector2(6, 3)), Color("#b58a58"))
	# Brazos a ambos lados y cuello.
	draw_line(Vector2(-8, -7), Vector2(-13, 3), body_color.darkened(0.18), 5)
	draw_line(Vector2(8, -7), Vector2(13, 3), body_color.darkened(0.18), 5)
	draw_rect(Rect2(Vector2(-3, -15), Vector2(6, 6)), Color("#c99570"))
	draw_circle(Vector2(0, -22), 8, Color("#d9ad82"))
	draw_arc(Vector2(0, -22), 8, PI, TAU, 18, Color("#594336"), 4)
	# Detalles funcionales según el oficio.
	if actor_role == "Guardiana" or actor_role == "Aprendiz de guardia":
		draw_line(Vector2(-11, -8), Vector2(11, -8), Color("#d7c18b"), 2)
		draw_circle(Vector2(0, -2), 3, Color("#b9c7c7"))
	elif actor_role == "Cartógrafo":
		draw_rect(Rect2(Vector2(7, -9), Vector2(5, 11)), Color("#c8b78c"))
		draw_line(Vector2(9, -7), Vector2(9, -1), Color("#786448"), 1)
	elif actor_role == "Herborista":
		draw_circle(Vector2(11, -3), 4, Color("#91b56b"))
		draw_line(Vector2(11, -7), Vector2(14, -12), Color("#557d49"), 2)
	elif actor_role == "Artesano":
		draw_rect(Rect2(Vector2(-14, -2), Vector2(5, 8)), Color("#9b7652"))
	elif actor_role == "Comerciante":
		draw_circle(Vector2(0, -33), 10, Color("#b18a55"))
		draw_line(Vector2(-8, -29), Vector2(8, -29), Color("#e0c78e"), 3)
	elif actor_role == "Granjero":
		draw_line(Vector2(-10, -14), Vector2(10, -14), Color("#d9bd78"), 3)
	# Rasgos individuales: cada habitante tiene una pieza reconocible además del color y oficio.
	match actor_name:
		"Maela":
			draw_circle(Vector2(-10, -7), 5, Color("#aeb9b0"))
			draw_circle(Vector2(-10, -7), 2, Color("#e5d5a1"))
			draw_line(Vector2(-5, -11), Vector2(5, -4), Color("#d7c18b"), 2)
		"Taren":
			draw_rect(Rect2(Vector2(8, -5), Vector2(6, 12)), Color("#b69a68"))
			draw_line(Vector2(9, -3), Vector2(13, -3), Color("#6b5740"), 1)
			draw_line(Vector2(9, 1), Vector2(13, 1), Color("#6b5740"), 1)
		"Iria":
			draw_line(Vector2(-7, -27), Vector2(-12, -34), Color("#557d49"), 2)
			draw_circle(Vector2(-13, -35), 3, Color("#e4c77e"))
			draw_circle(Vector2(10, 1), 4, Color("#9a704d"))
		"Eldo":
			draw_rect(Rect2(Vector2(-7, 0), Vector2(14, 9)), Color("#76543e"))
			draw_line(Vector2(12, -10), Vector2(17, -2), Color("#9a9da0"), 3)
			draw_rect(Rect2(Vector2(14, -13), Vector2(6, 5)), Color("#8b9293"))
		"Nima":
			draw_rect(Rect2(Vector2(-8, -1), Vector2(16, 11)), Color("#e0c6b0"))
			draw_line(Vector2(-5, -28), Vector2(2, -31), Color("#d77d9c"), 3)
			draw_circle(Vector2(3, -31), 2, Color("#f1c4d2"))
		"Borin":
			draw_arc(Vector2(0, -25), 10, PI, TAU, 20, Color("#c9a45f"), 4)
			draw_line(Vector2(-11, -25), Vector2(11, -25), Color("#d9bd78"), 3)
			draw_circle(Vector2(10, 1), 4, Color("#a47a4f"))
		"Sella":
			draw_arc(Vector2(0, -26), 10, PI, TAU, 20, Color("#80649a"), 4)
			draw_circle(Vector2(10, 0), 4, Color("#e3bd70"))
			draw_circle(Vector2(10, 0), 2, Color("#fff0b7"))
		"Oren":
			draw_line(Vector2(-7, -29), Vector2(7, -29), Color("#8eafc5"), 3)
			draw_line(Vector2(12, -7), Vector2(17, 7), Color("#9da6a8"), 3)
			draw_circle(Vector2(17, 7), 2, Color("#d6bd83"))
	# Ojos, nariz y flequillo dan lectura facial a tamaño de teléfono.
	draw_circle(Vector2(-3, -22), 1.25, Color("#49362f"))
	draw_circle(Vector2(3, -22), 1.25, Color("#49362f"))
	draw_circle(Vector2(0, -18), 1.0, Color("#b77e67"))
	draw_set_transform(Vector2.ZERO)
	if quest_available:
		var pulse := 0.78 + 0.22 * sin(bob_phase * 3.2)
		var marker := PackedVector2Array([Vector2(0, -57), Vector2(6, -51), Vector2(0, -45), Vector2(-6, -51)])
		draw_colored_polygon(marker, Color(1.0, 0.79, 0.31, pulse))
		draw_polyline(PackedVector2Array([marker[0], marker[1], marker[2], marker[3], marker[0]]), Color("#fff0b5"), 1.5, true)
	draw_string(ThemeDB.fallback_font, Vector2(-42, -48), actor_name, HORIZONTAL_ALIGNMENT_CENTER, 84, 12, Color("#fff1d0"))

func _draw_enemy() -> void:
	var wobble := sin(bob_phase * 5.0) * 2.0
	draw_set_transform(Vector2(0, -17), 0.0, Vector2(1.16, 0.84) if combat_state == "hit" else (Vector2(1.08, 1.12) if combat_state == "windup" else (Vector2(0.94, 0.9) if combat_state == "recover" else Vector2.ONE)))
	draw_ellipse_shadow(Vector2(0, 9), Vector2(20, 9))
	if actor_name == "Limo sombrío":
		draw_circle(Vector2(0, wobble), 18, Color("#f1d6bd") if combat_state == "hit" else Color("#302d43"))
		draw_colored_polygon(PackedVector2Array([Vector2(-13, -10 + wobble), Vector2(-19, -29 + wobble), Vector2(-4, -18 + wobble)]), Color("#665477"))
		draw_colored_polygon(PackedVector2Array([Vector2(13, -10 + wobble), Vector2(19, -29 + wobble), Vector2(4, -18 + wobble)]), Color("#665477"))
		draw_circle(Vector2(-6, -5 + wobble), 4, Color("#f2a66f"))
		draw_circle(Vector2(6, -5 + wobble), 4, Color("#f2a66f"))
		draw_arc(Vector2(-7, -8 + wobble), 7.0, 3.6, 5.8, 12, Color(0.77, 0.65, 0.91, 0.5), 2.0)
		draw_arc(Vector2.ZERO, 23.0, 3.3, 6.1, 24, Color(0.53, 0.34, 0.69, 0.55), 3.0)
	else:
		draw_circle(Vector2(0, wobble), 15, Color("#f1d6bd") if combat_state == "hit" else body_color)
		draw_circle(Vector2(-11, 3 + wobble), 7, Color("#5b9a83"))
		draw_circle(Vector2(11, 3 + wobble), 7, Color("#5b9a83"))
		draw_circle(Vector2(-5, -5 + wobble), 3, Color("#e6f4c8"))
		draw_circle(Vector2(6, -5 + wobble), 3, Color("#e6f4c8"))
		draw_arc(Vector2(-5, -8 + wobble), 7.0, 3.5, 5.7, 12, Color(0.83, 0.96, 0.84, 0.48), 2.0)
		draw_circle(Vector2(-10, -12 + wobble), 2.5, Color(0.92, 1.0, 0.88, 0.8))
		draw_arc(Vector2(0, 1 + wobble), 7.0, 0.2, 2.9, 12, Color("#263d38"), 2.0)
	if combat_state == "windup":
		draw_arc(Vector2.ZERO, 25.0, 0.0, TAU, 32, Color("#f2b45d"), 4.0)
	elif combat_state == "recover":
		draw_arc(Vector2.ZERO, 22.0, 0.0, TAU, 32, Color(0.7, 0.8, 0.7, 0.45), 2.0)
	elif combat_state == "hit":
		draw_arc(Vector2.ZERO, 25.0, 0.0, TAU, 32, Color("#f5e8bd"), 3.0)
	draw_rect(Rect2(Vector2(-17, -28), Vector2(34, 5)), Color("#342d2b"))
	draw_rect(Rect2(Vector2(-17, -28), Vector2(34.0 * float(health) / float(max_health), 5)), Color("#cf6658"))
	draw_set_transform(Vector2.ZERO)

func draw_ellipse_shadow(center: Vector2, radii: Vector2) -> void:
	var points := PackedVector2Array()
	for i in range(20):
		var angle := TAU * float(i) / 20.0
		points.append(center + Vector2(cos(angle) * radii.x, sin(angle) * radii.y))
	draw_colored_polygon(points, Color(0.08, 0.12, 0.08, 0.35))
