class_name TallGrass
extends Node3D
## Patches of tall grass. Blades part around the walker, spring back behind him and shed leaves.
## Looks only: where wild creatures appear is decided elsewhere.

const TRAIL := 8
## A new mark is left behind after this many metres.
const MARK_DISTANCE := 0.45
const LEAF_DISTANCE := 0.75
const LEAF_COLORS: Array[Color] = [Color("#9be333"), Color("#52bf33"), Color("#26943a")]

var _material := ShaderMaterial.new()
var _marks: Array[Vector3] = [] # x, z, age in seconds
var _walker := Vector2.INF
var _last_mark := Vector2.INF
var _to_next_leaves := 0.0


func _init() -> void:
	name = "TallGrass"
	_material.shader = load(ToonProps.SHADERS + "grass.gdshader")
	_send()


func add_patch(patch: Rect2, random: RandomNumberGenerator) -> void:
	var spots: Array[Transform3D] = []
	var half := patch.size * 0.5
	var z := patch.position.y
	while z <= patch.end.y:
		var x := patch.position.x
		while x <= patch.end.x:
			var place := Vector2(x + random.randf_range(-0.14, 0.14), z + random.randf_range(-0.12, 0.12))
			# Rounded corners and lower blades at the rim look less like a carpet.
			var edge := ((place - patch.get_center()) / half).length()
			if edge < 1.22:
				var size := random.randf_range(0.95, 1.25) * lerpf(1.0, 0.68, smoothstep(0.8, 1.2, edge))
				var turned := Basis(Vector3.UP, random.randf_range(-0.6, 0.6)).scaled(Vector3.ONE * size)
				spots.append(Transform3D(turned, Vector3(place.x, 0.0, place.y)))
			x += 0.36
		z += 0.34
	var many := MultiMesh.new()
	many.transform_format = MultiMesh.TRANSFORM_3D
	many.mesh = _clump()
	many.instance_count = spots.size()
	for i in spots.size():
		many.set_instance_transform(i, spots[i])
	var node := MultiMeshInstance3D.new()
	node.multimesh = many
	node.material_override = _material
	node.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	add_child(node)


## Tells the grass where the walker stands, or Vector2.INF when he is outside it.
func press(place: Vector2, walked := 0.0) -> void:
	if place.is_finite() and not _walker.is_finite():
		_shed(place, 10)
		_to_next_leaves = LEAF_DISTANCE
	if not place.is_finite() and _walker.is_finite():
		_mark(_walker)
	_walker = place
	if not place.is_finite():
		return
	if not _last_mark.is_finite() or _last_mark.distance_to(place) > MARK_DISTANCE:
		_mark(place)
	_to_next_leaves -= walked
	if _to_next_leaves <= 0.0:
		_to_next_leaves = LEAF_DISTANCE
		_shed(place, 4)


## Strong shake, for the moment a wild creature jumps out.
func burst(place: Vector2) -> void:
	_mark(place)
	_shed(place, 26)


func _mark(place: Vector2) -> void:
	_last_mark = place
	_marks.push_front(Vector3(place.x, place.y, 0.0))
	_marks.resize(mini(_marks.size(), TRAIL - 1))


func _process(delta: float) -> void:
	for i in _marks.size():
		_marks[i].z += delta
	_send()


func _send() -> void:
	var trail := PackedVector3Array()
	trail.resize(TRAIL)
	if _walker.is_finite():
		trail[0] = Vector3(_walker.x, _walker.y, 0.6)
	for i in _marks.size():
		trail[i + 1] = Vector3(_marks[i].x, _marks[i].y, spring(_marks[i].z))
	_material.set_shader_parameter("trail", trail)


## Strength of a mark after some seconds: back up, a little too far, then still.
static func spring(age: float) -> float:
	return 0.6 * exp(-4.0 * age) * cos(9.0 * age)


## Seven curved blades. UV.y is the height share, UV.x the side of the blade.
static func _clump() -> ArrayMesh:
	var tool := SurfaceTool.new()
	tool.begin(Mesh.PRIMITIVE_TRIANGLES)
	tool.set_normal(Vector3.UP)
	# root x, root z, height, sideways bend
	for blade: Vector4 in [
		Vector4(-0.2, -0.05, 0.62, -0.3), Vector4(-0.12, 0.06, 0.86, -0.16), Vector4(-0.05, -0.08, 1.02, -0.05),
		Vector4(0.03, 0.05, 0.92, 0.07), Vector4(0.1, -0.04, 1.0, 0.14), Vector4(0.17, 0.07, 0.76, 0.24),
		Vector4(0.23, 0.0, 0.55, 0.34),
	]:
		var steps := 4
		for i in steps:
			var low := float(i) / steps
			var high := float(i + 1) / steps
			var corners: Array[Vector3] = []
			for corner: Vector2 in [Vector2(0, low), Vector2(1, low), Vector2(1, high), Vector2(0, high)]:
				var wide := 0.075 * (1.0 - pow(corner.y, 2.2))
				corners.append(Vector3(
					blade.x + blade.w * corner.y * corner.y + (corner.x - 0.5) * 2.0 * wide,
					blade.z * corner.y - 0.02, blade.y
				))
			var sides: Array[Vector2] = [Vector2(0, low), Vector2(1, low), Vector2(1, high), Vector2(0, high)]
			for index: int in [0, 2, 1, 0, 3, 2]:
				tool.set_uv(sides[index])
				tool.add_vertex(corners[index])
	return tool.commit()


## A few leaves thrown up from the grass.
func _shed(place: Vector2, amount: int) -> void:
	var leaf := PrismMesh.new()
	leaf.size = Vector3(0.17, 0.3, 0.015)
	var material := StandardMaterial3D.new()
	material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	material.vertex_color_use_as_albedo = true
	material.vertex_color_is_srgb = true
	leaf.material = material
	var colors := Gradient.new()
	colors.interpolation_mode = Gradient.GRADIENT_INTERPOLATE_CONSTANT
	colors.offsets = [0.0, 0.34, 0.67]
	colors.colors = LEAF_COLORS
	var shrink := Curve.new()
	shrink.add_point(Vector2(0.0, 1.0))
	shrink.add_point(Vector2(0.6, 0.9))
	shrink.add_point(Vector2(1.0, 0.0))
	var leaves := CPUParticles3D.new()
	leaves.mesh = leaf
	leaves.amount = amount
	leaves.lifetime = 0.8
	leaves.one_shot = true
	leaves.explosiveness = 0.9
	leaves.emission_shape = CPUParticles3D.EMISSION_SHAPE_SPHERE
	leaves.emission_sphere_radius = 0.35
	leaves.direction = Vector3.UP
	leaves.spread = 55.0
	leaves.initial_velocity_min = 1.6
	leaves.initial_velocity_max = 3.4
	leaves.gravity = Vector3(0.0, -6.5, 0.0)
	leaves.damping_min = 1.0
	leaves.damping_max = 2.0
	leaves.angle_min = -180.0
	leaves.angle_max = 180.0
	leaves.angular_velocity_min = -360.0
	leaves.angular_velocity_max = 360.0
	leaves.scale_amount_min = 0.7
	leaves.scale_amount_max = 1.2
	leaves.scale_amount_curve = shrink
	leaves.color_initial_ramp = colors
	leaves.position = Vector3(place.x, 0.75, place.y + 0.25)
	add_child(leaves)
	leaves.emitting = true
	leaves.finished.connect(leaves.queue_free)
