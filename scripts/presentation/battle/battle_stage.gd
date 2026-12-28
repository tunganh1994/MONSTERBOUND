class_name BattleStage
extends ToonProps
## The place where a battle is shown. Plays movements and effects; knows no battle rules.

const PITCH_DEGREES := 13.0
const OWN_PLACE := Vector3(-2.3, 0.0, 1.3)
const WILD_PLACE := Vector3(2.7, 0.0, -1.2)
const ARIS_PLACE := Vector3(-4.7, 0.0, 2.1)
const CRYSTAL := Color("#8ff0ff")

var _figures: Dictionary[Battle.Team, Standee] = {}
var _time := 0.0

@onready var _aris: Sprite3D = $Aris


func _ready() -> void:
	_random.seed = 77
	_make_materials()
	_build_lawn()
	for tree: Vector4 in [
		Vector4(-7.4, -4.6, 0.95, 0), Vector4(-3.6, -7.4, 0.9, 1), Vector4(0.6, -8.6, 0.95, 0),
		Vector4(4.8, -7.6, 0.9, 1), Vector4(8.6, -4.8, 1.0, 0), Vector4(-11.5, -8.0, 1.0, 1), Vector4(12.4, -8.2, 1.0, 0),
	]:
		_tree(Vector3(tree.x, 0.0, tree.y), tree.z, tree.w > 0.0)
	_rock(Vector3(6.6, 0.0, -1.6), 0.9, 0.95)
	_rock(Vector3(-6.4, 0.0, -1.4), 1.1, 0.95)
	_flowers(-4.4, -1.9, 4, 0.6, PINK)
	_flowers(5.2, 1.3, 4, 0.6, YELLOW)
	_flowers(0.2, -3.0, 5, 0.7, WHITE)
	_flowers(0.4, 3.0, 4, 0.6, PURPLE)
	_aris.position = ARIS_PLACE + _aris.position
	var aris_shadow := Standee.shadow(1.7)
	aris_shadow.position += ARIS_PLACE
	add_child(aris_shadow)


func _build_lawn() -> void:
	var lawn := MeshInstance3D.new()
	var plane := PlaneMesh.new()
	plane.size = Vector2(80.0, 60.0)
	lawn.mesh = plane
	lawn.position.z = -10.0
	var material := ShaderMaterial.new()
	material.shader = load(SHADERS + "ground.gdshader")
	lawn.material_override = material
	add_child(lawn)
	var spots: Array[Transform3D] = []
	for i in 60:
		spots.append(_tuft_place(_random.randf_range(-9.0, 9.0), _random.randf_range(-6.0, 4.0), _random.randf_range(0.6, 1.1)))
	_scatter("GrassTufts", _tuft_mesh(), "tuft", spots)


func _process(delta: float) -> void:
	# Quiet breathing, so that the still placeholder drawings do not look frozen.
	_time += delta
	for team in _figures:
		var figure := _figures[team]
		if figure.has_meta("rest"):
			var rest: float = figure.get_meta("rest")
			figure.scale.y = rest * (1.0 + 0.012 * sin(_time * 2.6 + int(team) * 1.7))


func show_creature(team: Battle.Team, species_id: String) -> void:
	if _figures.has(team):
		_figures[team].get_parent().queue_free()
	var root := Node3D.new()
	root.position = OWN_PLACE if team == Battle.Team.PLAYER else WILD_PLACE
	var figure := Standee.create(species_id, PITCH_DEGREES, team == Battle.Team.WILD)
	root.add_child(figure)
	root.add_child(Standee.shadow(2.0))
	add_child(root)
	_figures[team] = figure
	var full := figure.scale
	figure.scale = Vector3.ONE * 0.05
	var tween := create_tween()
	tween.tween_property(figure, "scale", full, 0.35).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	await tween.finished
	if is_instance_valid(figure):
		figure.set_meta("rest", full.y)


## Dash towards the opponent and back. Returns at the moment of contact.
func play_attack(team: Battle.Team) -> void:
	var figure := _figures[team]
	var other := Battle.Team.WILD if team == Battle.Team.PLAYER else Battle.Team.PLAYER
	var way := (_figures[other].global_position - figure.global_position) * 0.35 + Vector3.UP * 0.35
	var tween := create_tween()
	tween.tween_property(figure, "position", -way * 0.15, 0.16).set_ease(Tween.EASE_OUT)
	tween.tween_property(figure, "position", way, 0.12).set_ease(Tween.EASE_IN)
	await tween.finished
	create_tween().tween_property(figure, "position", Vector3.ZERO, 0.28).set_ease(Tween.EASE_OUT)


func play_hit(team: Battle.Team, type: String, strong: bool) -> void:
	var figure := _figures[team]
	_burst(figure.global_position + Vector3(0.0, 0.9, 0.3), _type_color(type), 22 if strong else 12)
	var tween := create_tween()
	for i in 3:
		tween.tween_property(figure, "position:x", 0.16 if i % 2 == 0 else -0.16, 0.05)
		tween.parallel().tween_property(figure, "modulate", Color(1.0, 0.45, 0.4), 0.05)
	tween.tween_property(figure, "position:x", 0.0, 0.06)
	tween.parallel().tween_property(figure, "modulate", Color.WHITE, 0.12)
	await tween.finished


func play_faint(team: Battle.Team) -> void:
	var figure := _figures[team]
	figure.remove_meta("rest")
	var tween := create_tween()
	tween.tween_property(figure, "scale:y", figure.scale.y * 0.05, 0.45).set_ease(Tween.EASE_IN)
	tween.parallel().tween_property(figure, "modulate:a", 0.0, 0.45)
	await tween.finished
	figure.get_parent().hide()


## The bond crystal: it floats over, glows around the creature, then holds or bursts.
func play_capture(caught: bool) -> void:
	var figure := _figures[Battle.Team.WILD]
	var full := figure.scale
	figure.remove_meta("rest")
	var crystal := _crystal()
	crystal.position = ARIS_PLACE + Vector3(0.6, 1.5, 0.2)
	add_child(crystal)
	var goal := WILD_PLACE + Vector3(0.0, 1.5, 0.3)
	var tween := create_tween()
	tween.tween_property(crystal, "position:x", goal.x, 0.7)
	tween.parallel().tween_property(crystal, "position:z", goal.z, 0.7)
	tween.parallel().tween_property(crystal, "position:y", 3.0, 0.35).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD)
	tween.parallel().tween_property(crystal, "position:y", goal.y, 0.35).set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_QUAD).set_delay(0.35)
	tween.parallel().tween_property(crystal, "rotation:y", TAU * 1.5, 0.7)
	tween.tween_property(figure, "modulate", CRYSTAL * 1.4, 0.25)
	tween.parallel().tween_property(figure, "scale", full * 0.04, 0.4).set_ease(Tween.EASE_IN)
	tween.parallel().tween_property(figure, "position:y", 1.4, 0.4)
	for i in 3 if caught else 2:
		tween.tween_property(crystal, "scale", Vector3.ONE * 1.35, 0.18)
		tween.tween_property(crystal, "scale", Vector3.ONE, 0.28)
	await tween.finished
	_burst(goal, CRYSTAL, 34 if caught else 18)
	if caught:
		figure.hide()
		await get_tree().create_timer(0.5).timeout
		return
	crystal.queue_free()
	var back := create_tween()
	back.tween_property(figure, "scale", full, 0.3).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	back.parallel().tween_property(figure, "position:y", 0.0, 0.25)
	back.parallel().tween_property(figure, "modulate", Color.WHITE, 0.3)
	await back.finished
	figure.set_meta("rest", full.y)


func _crystal() -> MeshInstance3D:
	var mesh := SphereMesh.new()
	mesh.radius = 0.2
	mesh.height = 0.72
	mesh.radial_segments = 6
	mesh.rings = 1
	var material := StandardMaterial3D.new()
	material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	material.albedo_color = CRYSTAL
	material.next_pass = _materials["ink"]
	var node := MeshInstance3D.new()
	node.mesh = mesh
	node.material_override = material
	return node


func _burst(place: Vector3, color: Color, amount: int) -> void:
	var material := StandardMaterial3D.new()
	material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	material.albedo_color = color
	var grain := SphereMesh.new()
	grain.radius = 0.09
	grain.height = 0.18
	grain.radial_segments = 8
	grain.rings = 4
	grain.material = material
	var shrink := Curve.new()
	shrink.add_point(Vector2(0.0, 1.0))
	shrink.add_point(Vector2(1.0, 0.0))
	var burst := CPUParticles3D.new()
	burst.mesh = grain
	burst.amount = amount
	burst.lifetime = 0.55
	burst.one_shot = true
	burst.explosiveness = 0.95
	burst.spread = 180.0
	burst.initial_velocity_min = 2.0
	burst.initial_velocity_max = 4.5
	burst.gravity = Vector3(0.0, -5.0, 0.0)
	burst.scale_amount_curve = shrink
	burst.position = place
	add_child(burst)
	burst.emitting = true
	burst.finished.connect(burst.queue_free)


static func _type_color(type: String) -> Color:
	return UiStyle.TYPE_COLORS.get(type, Color.WHITE)
