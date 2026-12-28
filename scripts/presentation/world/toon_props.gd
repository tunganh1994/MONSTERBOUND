class_name ToonProps
extends Node3D
## Cel-shaded trees, rocks, lamps, flowers and grass built from simple shapes.
## Temporary scenery taken over from the ARIS-2D-001 experiment, not production art.
## An area extends this class and places the props.

const SHADERS := "res://shaders/world/"
const SHADE_LAYER := 2

const PINK: Array[Color] = [Color("#ff6f9f"), Color("#ff9cba")]
const CORAL: Array[Color] = [Color("#ff7c74"), Color("#ffa79a")]
const WHITE: Array[Color] = [Color("#f4fbff"), Color("#d9efff")]
const YELLOW: Array[Color] = [Color("#ffd92e"), Color("#ffe976")]
const PURPLE: Array[Color] = [Color("#a184f2"), Color("#c3aeff")]
const MAGENTA: Array[Color] = [Color("#ee5cc0"), Color("#ff94d8")]

var _random := RandomNumberGenerator.new()
var _materials: Dictionary[String, Material] = {}
var _flower_meshes: Dictionary[Color, ArrayMesh] = {}


# --- helpers -----------------------------------------------------------------

func _make_materials() -> void:
	_toon("leaf", "#7ad62a", "#45ad24", "#1a7430", {facet_size = 1.5, facet_strength = 0.12, lit_edge = 0.74, mid_edge = 0.12})
	_toon("leaf_back", "#49b83a", "#22903f", "#0b5a3e", {facet_size = 0.8, facet_strength = 0.12, lit_edge = 0.62})
	_toon("leaf_far", "#38a94c", "#1c8449", "#0d5a48", {facet_size = 0.7, facet_strength = 0.1, lit_edge = 0.6})
	_toon("trunk", "#a2623a", "#87502f", "#6a3a28", {facet_size = 2.0, facet_strength = 0.35, lit_edge = 0.55})
	_toon("trunk_far", "#5d4a3e", "#4a3a38", "#2f2c35", {facet_strength = 0.0})
	_toon("rock", "#aaa6b8", "#85819a", "#565370", {facet_size = 1.0, facet_strength = 0.05, lit_edge = 0.66,
		mid_edge = 0.22, moss = true, moss_lit = Color("#a0dc22"), moss_mid = Color("#74bd20")})
	_toon("cliff", "#9c6650", "#7a4a40", "#4d2d33", {facet_size = 0.8, facet_stretch = Vector3(1.0, 0.22, 1.0), facet_strength = 0.28, lit_edge = 0.52,
		haze_amount = 0.2})
	_toon("cliff_grass", "#4fae3a", "#36953a", "#1c6a3e", {facet_strength = 0.1, haze_amount = 0.2})
	_toon("lamp", "#6b4638", "#4a2f2b", "#2c1c20", {facet_strength = 0.0})
	_toon("corner_leaf", "#1f9a6a", "#0c6f5e", "#074a4e", {facet_strength = 0.0, lit_edge = 0.55})
	_toon("herb", "#4fbf2a", "#2f9a2c", "#146a30", {facet_strength = 0.0, lit_edge = 0.5})
	_toon("tall_grass", "#35a336", "#1f8236", "#125c34", {facet_strength = 0.0, lit_edge = 0.4})
	_toon("tuft", "#7ed321", "#5fbe1c", "#2a8a2a", {facet_strength = 0.0, lit_edge = 0.4})
	for ink_name: String in ["ink", "ink_thin"]:
		var ink := ShaderMaterial.new()
		ink.shader = load(SHADERS + "ink.gdshader")
		ink.set_shader_parameter("width", 1.0 if ink_name == "ink" else 0.55)
		_materials[ink_name] = ink


	var flat := StandardMaterial3D.new()
	flat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	flat.albedo_color = Color("#0b2b31")
	_materials["ink_flat"] = flat


func _toon(key: String, lit: String, mid: String, dark: String, extra: Dictionary) -> void:
	var material := ShaderMaterial.new()
	material.shader = load(SHADERS + "toon.gdshader")
	material.set_shader_parameter("lit", Color(lit))
	material.set_shader_parameter("mid", Color(mid))
	material.set_shader_parameter("dark", Color(dark))
	for parameter: String in extra:
		material.set_shader_parameter(parameter, extra[parameter])
	_materials[key] = material


func _mesh(parent: Node3D, mesh: Mesh, material: String, ink := "", shadow := true) -> MeshInstance3D:
	var node := MeshInstance3D.new()
	node.mesh = mesh
	node.material_override = _materials[material]
	if ink != "":
		node.material_overlay = _materials[ink]
	if not shadow:
		node.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	parent.add_child(node)
	return node


func _group(group_name: String, place: Vector3) -> Node3D:
	var node := Node3D.new()
	node.name = group_name
	node.position = place
	add_child(node, true)
	return node


func _solid(parent: Node3D, radius: float, height: float) -> void:
	var body := StaticBody3D.new()
	var shape := CollisionShape3D.new()
	var cylinder := CylinderShape3D.new()
	cylinder.radius = radius
	cylinder.height = height
	shape.shape = cylinder
	shape.position.y = height * 0.5
	body.add_child(shape)
	parent.add_child(body)


static func _ball(radius: float, segments := 28) -> SphereMesh:
	var sphere := SphereMesh.new()
	sphere.radius = radius
	sphere.height = radius * 2.0
	sphere.radial_segments = segments
	sphere.rings = segments / 2
	return sphere


## Balls as (x, y, z, radius) merged into one mesh.
static func _cluster(balls: Array[Vector4], squash := 0.92, segments := 28) -> ArrayMesh:
	var tool := SurfaceTool.new()
	for ball in balls:
		tool.append_from(_ball(ball.w, segments), 0, Transform3D(
			Basis.from_scale(Vector3(1.0, squash, 1.0)), Vector3(ball.x, ball.y, ball.z)
		))
	return tool.commit()


## A tapering tube through the points.
static func _tube(points: PackedVector3Array, radii: PackedFloat32Array, sides := 14) -> ArrayMesh:
	var tool := SurfaceTool.new()
	tool.begin(Mesh.PRIMITIVE_TRIANGLES)
	for i in points.size():
		var along := (points[mini(i + 1, points.size() - 1)] - points[maxi(i - 1, 0)]).normalized()
		var side := along.cross(Vector3.FORWARD).normalized()
		var front := side.cross(along)
		for s in sides + 1:
			var angle := TAU * s / sides
			var normal := side * cos(angle) + front * sin(angle)
			tool.set_normal(normal)
			tool.add_vertex(points[i] + normal * radii[i])
	for i in points.size() - 1:
		for s in sides:
			var a := i * (sides + 1) + s
			for index: int in [a, a + 1, a + sides + 1, a + 1, a + sides + 2, a + sides + 1]:
				tool.add_index(index)
	return _outward(tool)


## Flips triangles whose winding disagrees with their normals.
static func _outward(tool: SurfaceTool) -> ArrayMesh:
	var data := tool.commit_to_arrays()
	var vertices: PackedVector3Array = data[Mesh.ARRAY_VERTEX]
	var normals: PackedVector3Array = data[Mesh.ARRAY_NORMAL]
	var indices: PackedInt32Array = data[Mesh.ARRAY_INDEX]
	for i in range(0, indices.size(), 3):
		var a := vertices[indices[i]]
		var face := (vertices[indices[i + 2]] - a).cross(vertices[indices[i + 1]] - a)
		if face.dot(normals[indices[i]] + normals[indices[i + 1]] + normals[indices[i + 2]]) < 0.0:
			var keep := indices[i + 1]
			indices[i + 1] = indices[i + 2]
			indices[i + 2] = keep
	data[Mesh.ARRAY_INDEX] = indices
	var mesh := ArrayMesh.new()
	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, data)
	return mesh


func _tuft_place(x: float, z: float, size: float) -> Transform3D:
	var basis := Basis(Vector3.UP, _random.randf_range(-0.5, 0.5)).scaled(Vector3.ONE * size)
	return Transform3D(basis, Vector3(x, 0.0, z))


func _scatter(node_name: String, mesh: Mesh, material: String, spots: Array[Transform3D]) -> void:
	var many := MultiMesh.new()
	many.transform_format = MultiMesh.TRANSFORM_3D
	many.mesh = mesh
	many.instance_count = spots.size()
	for i in spots.size():
		many.set_instance_transform(i, spots[i])
	var node := MultiMeshInstance3D.new()
	node.name = node_name
	node.multimesh = many
	node.material_override = _materials[material]
	node.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	add_child(node)


static func _tuft_mesh() -> ArrayMesh:
	var tool := SurfaceTool.new()
	tool.begin(Mesh.PRIMITIVE_TRIANGLES)
	tool.set_normal(Vector3(0.0, 1.0, 0.15).normalized())
	for blade: Vector3 in [Vector3(-0.12, 0.19, -0.13), Vector3(-0.05, 0.29, -0.03), Vector3(0.03, 0.25, 0.04), Vector3(0.1, 0.18, 0.14)]:
		var tip := Vector3(blade.x + blade.z, blade.y, 0.02)
		var left := Vector3(blade.x - 0.045, -0.03, 0.0)
		var right := Vector3(blade.x + 0.045, -0.03, 0.0)
		for point: Vector3 in [left, tip, right, left, right, tip]:
			tool.add_vertex(point)
	return tool.commit()


# --- props -------------------------------------------------------------------

func _tree(place: Vector3, size: float, mirrored: bool) -> Node3D:
	var tree := _group("Tree", place)
	tree.scale = Vector3.ONE * size
	# A negative scale would turn the contour inside out, so mirror the numbers instead.
	var m := -1.0 if mirrored else 1.0
	_mesh(tree, _tube(
		[Vector3(0, -0.1, 0), Vector3(0, 0.25, 0), Vector3(0, 1.0, 0), Vector3(0, 2.0, 0), Vector3(0, 3.0, 0)],
		[0.66, 0.5, 0.41, 0.42, 0.5]
	), "trunk", "ink")
	_mesh(tree, _tube([Vector3(0.1 * m, 1.35, 0.05), Vector3(0.65 * m, 1.95, 0.05), Vector3(1.25 * m, 2.6, 0)], [0.24, 0.2, 0.2]), "trunk", "ink")
	_mesh(tree, _tube([Vector3(-0.1 * m, 1.5, 0.05), Vector3(-0.6 * m, 2.0, 0.05), Vector3(-1.1 * m, 2.5, 0)], [0.2, 0.17, 0.17]), "trunk", "ink")
	# Leaf balls sit on a flattened dome: three rings and a top, larger ones in front.
	var balls: Array[Vector4] = [Vector4(0.0, 3.5, -0.2, 1.75), Vector4(0.1 * m, 5.0, 0.0, 0.85)]
	for ring: Vector4 in [Vector4(9, 1.95, 2.75, 0.78), Vector4(9, 2.15, 3.55, 0.86), Vector4(6, 1.25, 4.45, 0.88)]:
		for i in int(ring.x):
			var angle := TAU * (i + 0.5 * ring.z) / ring.x + _random.randf_range(-0.14, 0.14)
			balls.append(Vector4(
				cos(angle) * ring.y * m, ring.z + _random.randf_range(-0.16, 0.16),
				sin(angle) * ring.y * 0.72, ring.w * _random.randf_range(0.88, 1.16)
			))
	_mesh(tree, _cluster(balls), "leaf", "ink")
	_solid(tree, 0.5, 2.5)
	# The crown takes part in the shade test only; nobody collides with it.
	var crown := StaticBody3D.new()
	crown.collision_layer = SHADE_LAYER
	crown.collision_mask = 0
	var shape := CollisionShape3D.new()
	shape.shape = SphereShape3D.new()
	(shape.shape as SphereShape3D).radius = 2.0
	shape.position.y = 3.9
	crown.add_child(shape)
	tree.add_child(crown)
	return tree


## place is the middle of the front edge.
func _rock(place: Vector3, radius: float, height_factor: float) -> void:
	var rock := _group("Rock", place - Vector3(0, 0, radius * 0.72))
	var stone := _mesh(rock, _rock_mesh(), "rock", "ink")
	stone.scale = Vector3(radius, radius * height_factor, radius * 0.86)
	_solid(rock, radius * 0.86, 1.5)
	var tufts: Array[Transform3D] = []
	for i in 9:
		var angle := lerpf(-0.2, PI + 0.2, i / 8.0) + _random.randf_range(-0.1, 0.1)
		var spot := rock.position + Vector3(cos(angle) * radius, 0.0, sin(angle) * radius * 0.9)
		tufts.append(_tuft_place(spot.x, spot.z, _random.randf_range(0.6, 0.95)))
	_scatter("RockTufts", _tuft_mesh(), "tuft", tufts)


func _lamp(place: Vector3, size: float) -> void:
	var lamp := _group("Lamp", place)
	lamp.scale = Vector3.ONE * size
	_mesh(lamp, _tube([Vector3(0, 0, 0), Vector3(0, 0.22, 0), Vector3(0, 0.24, 0)], [0.17, 0.17, 0.1]), "lamp", "ink")
	_mesh(lamp, _tube([Vector3(0, 0.2, 0), Vector3(0, 3.0, 0)], [0.095, 0.085]), "lamp", "ink")
	_mesh(lamp, _tube([Vector3(0, 2.95, 0), Vector3(0, 3.0, 0), Vector3(0, 3.16, 0), Vector3(0, 3.18, 0)], [0.1, 0.17, 0.17, 0.12]), "lamp", "ink")
	_mesh(lamp, _tube([Vector3(0, 3.62, 0), Vector3(0, 3.66, 0), Vector3(0, 3.82, 0), Vector3(0, 3.9, 0), Vector3(0, 4.0, 0)], [0.05, 0.33, 0.22, 0.07, 0.01], 20), "lamp", "ink")
	var bulb := MeshInstance3D.new()
	bulb.name = "Bulb"
	bulb.mesh = _ball(0.25, 20)
	bulb.position.y = 3.4
	var light := StandardMaterial3D.new()
	light.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	light.albedo_color = Color("#fff0b8")
	bulb.material_override = light
	bulb.material_overlay = _materials["ink"]
	bulb.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	lamp.add_child(bulb)
	var glow := MeshInstance3D.new()
	glow.name = "Glow"
	var quad := QuadMesh.new()
	quad.size = Vector2.ONE * 1.5
	glow.mesh = quad
	glow.position.y = 3.4
	var glow_material := ShaderMaterial.new()
	glow_material.shader = load(SHADERS + "glow.gdshader")
	glow.material_override = glow_material
	glow.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	lamp.add_child(glow)
	_solid(lamp, 0.2, 2.0)


## Half-buried lump: a ball cut by a few planes, which leaves large flat faces.
func _rock_mesh() -> ArrayMesh:
	var planes: Array[Vector4] = []
	for i in 15:
		var angle := TAU * i / 15.0 * 4.0 + _random.randf_range(-0.3, 0.3)
		var up := _random.randf_range(0.05, 0.85)
		var normal := Vector3(cos(angle), up, sin(angle)).normalized()
		planes.append(Vector4(normal.x, normal.y, normal.z, _random.randf_range(0.86, 0.95)))
	planes.append(Vector4(0.05, 1.0, 0.1, 0.86))
	var tool := SurfaceTool.new()
	tool.begin(Mesh.PRIMITIVE_TRIANGLES)
	var sides := 56
	var rings := 26
	for r in rings + 1:
		var up := lerpf(-0.2, PI * 0.5, float(r) / rings)
		for s in sides + 1:
			var around := TAU * s / sides
			var ray := Vector3(cos(up) * cos(around), sin(up), cos(up) * sin(around))
			var reach := 1.0
			var normal := ray
			for plane in planes:
				var facing := ray.dot(Vector3(plane.x, plane.y, plane.z).normalized())
				if facing > 0.05 and plane.w / facing < reach:
					reach = plane.w / facing
					normal = Vector3(plane.x, plane.y, plane.z).normalized()
			tool.set_normal(normal.lerp(ray, 0.25).normalized())
			tool.add_vertex(ray * reach)
	for r in rings:
		for s in sides:
			var a := r * (sides + 1) + s
			for index: int in [a, a + 1, a + sides + 1, a + 1, a + sides + 2, a + sides + 1]:
				tool.add_index(index)
	return _outward(tool)


func _flowers(x: float, z: float, count: int, spread: float, colors: Array[Color]) -> void:
	var patch := _group("Flowers", Vector3(x, 0.0, z))
	for i in count:
		var angle := TAU * i / count + _random.randf_range(-0.3, 0.3)
		var out := spread * (_random.randf_range(0.55, 0.9) if count > 2 else 0.6)
		var foot := Vector3(cos(angle) * out, 0.0, sin(angle) * out * 0.75)
		var height := _random.randf_range(0.26, 0.38)
		_mesh(patch, _tube([foot, foot + Vector3(0.02, height, 0)], [0.022, 0.018], 6), "herb", "", false)
		for side: float in [-1.0, 0.0, 1.0]:
			var leaf := _mesh(patch, _leaf_mesh(0.44, 0.24, 0.16), "herb", "ink_thin", false)
			leaf.position = foot
			leaf.rotation.y = side * 1.35 + _random.randf_range(-0.35, 0.35)
		var bloom := _mesh(patch, _blossom(colors[0], colors[1]), "herb", "ink_thin")
		bloom.material_override = _petal_material()
		bloom.position = foot + Vector3(0.02, height, 0.0)
		# Tilted up towards the camera, each one a little differently.
		bloom.rotation = Vector3(
			0.62 + _random.randf_range(-0.2, 0.2), _random.randf_range(-0.3, 0.3), _random.randf_range(-0.25, 0.25)
		)
		bloom.scale = Vector3.ONE * _random.randf_range(0.95, 1.15)


func _petal_material() -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	material.vertex_color_use_as_albedo = true
	material.vertex_color_is_srgb = true
	return material


## Five round petals and a yellow heart, colours stored in the vertices.
func _blossom(petal: Color, inner: Color) -> ArrayMesh:
	if _flower_meshes.has(petal):
		return _flower_meshes[petal]
	var tool := SurfaceTool.new()
	tool.begin(Mesh.PRIMITIVE_TRIANGLES)
	for i in 5:
		var turn := Basis(Vector3.UP, TAU * i / 5.0)
		_blob(tool, turn * Vector3(0, 0.0, -0.125), turn, Vector3(0.09, 0.03, 0.105), petal, inner)
	_blob(tool, Vector3(0, 0.025, 0), Basis(), Vector3(0.06, 0.035, 0.06), Color("#ffc928"), Color("#ffe25a"))
	tool.index()
	_flower_meshes[petal] = _outward(tool)
	return _flower_meshes[petal]


static func _blob(tool: SurfaceTool, center: Vector3, turn: Basis, size: Vector3, color: Color, top: Color) -> void:
	var points: Array[Vector3] = []
	for r in 7:
		for s in 13:
			var up := PI * r / 6.0
			var around := TAU * s / 12.0
			points.append(Vector3(sin(up) * cos(around), cos(up), sin(up) * sin(around)))
	for r in 6:
		for s in 12:
			var a := r * 13 + s
			for index: int in [a, a + 1, a + 13, a + 1, a + 14, a + 13]:
				var p := points[index]
				tool.set_color(top if r < 2 else color)
				tool.set_normal((turn * (p / size)).normalized())
				tool.add_vertex(center + turn * (p * size))


## Pointed leaf lying along +Z, arched upwards.
static func _leaf_mesh(length: float, width: float, arch: float) -> ArrayMesh:
	var tool := SurfaceTool.new()
	tool.begin(Mesh.PRIMITIVE_TRIANGLES)
	var steps := 12
	for i in steps + 1:
		var t := float(i) / steps
		var half := width * 0.5 * pow(sin(PI * pow(t, 0.7)), 0.8) + 0.001
		var y := arch * sin(PI * 0.62 * t) * 1.2
		for s in 3:
			var x := (s - 1) * half
			tool.set_normal(Vector3((s - 1) * 0.75, 1.0, -0.2).normalized())
			tool.add_vertex(Vector3(x, y - absf(s - 1) * half * 0.35 + 0.02, t * length))
	for i in steps:
		for s in 2:
			var a := i * 3 + s
			for index: int in [a, a + 1, a + 3, a + 1, a + 4, a + 3]:
				tool.add_index(index)
	return _outward(tool)
