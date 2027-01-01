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
	draw_ellipse_shadow(Vector2(0, 13), Vector2(13, 6))
	draw_rect(Rect2(Vector2(-8, 2), Vector2(7, 13)), Color("#51443a"))
	draw_rect(Rect2(Vector2(1, 2), Vector2(7, 13)), Color("#51443a"))
	draw_circle(Vector2(0, -5), 13, body_color)
	draw_circle(Vector2(0, -18), 8, Color("#d9ad82"))
	draw_arc(Vector2(0, -18), 8, PI, TAU, 18, Color("#594336"), 4)
	draw_set_transform(Vector2.ZERO)
	draw_string(ThemeDB.fallback_font, Vector2(-36, -47), actor_name, HORIZONTAL_ALIGNMENT_CENTER, 72, 12, Color("#fff1d0"))

func _draw_enemy() -> void:
	var wobble := sin(bob_phase * 5.0) * 2.0
	draw_set_transform(Vector2(0, -17), 0.0, Vector2(1.16, 0.84) if combat_state == "hit" else Vector2.ONE)
	draw_ellipse_shadow(Vector2(0, 9), Vector2(20, 9))
	if actor_name == "Limo sombrío":
		draw_circle(Vector2(0, wobble), 18, Color("#f1d6bd") if combat_state == "hit" else Color("#302d43"))
		draw_colored_polygon(PackedVector2Array([Vector2(-13, -10 + wobble), Vector2(-19, -29 + wobble), Vector2(-4, -18 + wobble)]), Color("#665477"))
		draw_colored_polygon(PackedVector2Array([Vector2(13, -10 + wobble), Vector2(19, -29 + wobble), Vector2(4, -18 + wobble)]), Color("#665477"))
		draw_circle(Vector2(-6, -5 + wobble), 4, Color("#f2a66f"))
		draw_circle(Vector2(6, -5 + wobble), 4, Color("#f2a66f"))
		draw_arc(Vector2.ZERO, 23.0, 3.3, 6.1, 24, Color(0.53, 0.34, 0.69, 0.55), 3.0)
	else:
		draw_circle(Vector2(0, wobble), 15, Color("#f1d6bd") if combat_state == "hit" else body_color)
		draw_circle(Vector2(-11, 3 + wobble), 7, Color("#5b9a83"))
		draw_circle(Vector2(11, 3 + wobble), 7, Color("#5b9a83"))
		draw_circle(Vector2(-5, -5 + wobble), 3, Color("#e6f4c8"))
		draw_circle(Vector2(6, -5 + wobble), 3, Color("#e6f4c8"))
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
