class_name PrototypeValley
extends RefCounted
## Builds the cel-shaded test valley from code. Run bake_valley.gd to save the
## result as a scene, so the game does not rebuild it at every start.
## Measurement code only, not a base for gameplay.

const SHADERS := "res://shaders/prototype/"
const LAMP_SPOTS: Array[Vector2] = [
	Vector2(-4.4, -2.2), Vector2(4.7, -2.4), Vector2(-11.5, 2.5), Vector2(11.5, 2.5),
]
const LAMP_HEIGHT := 5.0
const TREES := 5200
const TREE_TRIES := 90000
## Trees further back use simpler meshes; the last group is beyond shadow range.
const NEAR_TREES_Z := -60.0
const SHADOW_TREES_Z := -135.0

static var _noise := _make_noise()
static var _ridges := _make_ridges()

var _root := Node3D.new()
var _random := RandomNumberGenerator.new()
var _toon := _shader_material("toon")


static func height(x: float, z: float) -> float:
	var edge := -4.6 + 1.1 * sin(x * 0.33 + 1.0) + 0.6 * sin(x * 0.9)
	var ledge := 0.35 * _noise.get_noise_2d(x * 5.0, z * 5.0) + 0.5 * smoothstep(7.0, 14.0, absf(x))
	if z >= edge:
		return ledge
	var river_x := -14.0 + z * -0.02 + 22.0 * sin(z * 0.018)
	var from_river := absf(x - river_x)
	var valley := (
		-34.0 + 9.0 * smoothstep(26.0, 60.0, from_river)
		+ smoothstep(38.0, 170.0, from_river) * (34.0 + 34.0 * _noise.get_noise_2d(x * 0.55, z * 0.55))
		+ 4.0 * _noise.get_noise_2d(x * 2.0, z * 2.0) * smoothstep(20.0, 50.0, from_river)
	)
	var terrace := (
		smoothstep(-100.0, -106.0, z + 5.0 * _noise.get_noise_1d(x * 3.0))
		* smoothstep(36.0, 42.0, x) * (1.0 - smoothstep(120.0, 170.0, x))
	)
	valley = lerpf(valley, maxf(valley, 4.0 + 4.0 * _noise.get_noise_2d(x, z)), terrace)
	var far := smoothstep(-210.0, -330.0, z)
	valley = lerpf(valley, -22.0 + 40.0 * absf(_ridges.get_noise_2d(x * 0.5, z * 0.5)), far * 0.8)
	var mountains := smoothstep(-330.0, -520.0, z) * (1.0 - smoothstep(-560.0, -680.0, z))
	valley += mountains * (
		4.0 + 74.0 * pow(1.0 - absf(_ridges.get_noise_2d(x * 0.42 + 50.0, z * 0.3)), 2.6)
	)
	return lerpf(ledge, valley, smoothstep(0.0, 1.0, (edge - z) / 5.0))


func build() -> Node3D:
	_random.seed = 7
	_root.name = "Valley"
	_build_terrain()
	_build_forest()
	_build_meadow()
	_build_rocks()
	_build_framing_trees()
	_build_water()
	_build_lamps()
	return _root


static func _make_noise() -> FastNoiseLite:
	var noise := FastNoiseLite.new()
	noise.seed = 3
	noise.frequency = 0.02
	return noise


static func _make_ridges() -> FastNoiseLite:
	var noise := FastNoiseLite.new()
	noise.noise_type = FastNoiseLite.TYPE_SIMPLEX_SMOOTH
	noise.seed = 11
	noise.frequency = 0.012
	noise.fractal_octaves = 4
	return noise


func _build_terrain() -> void:
	var columns: Array[float] = []
	for i in 421:
		var u := i / 210.0 - 1.0
		columns.append(signf(u) * (absf(u) * 60.0 + pow(absf(u), 3.0) * 560.0))
	var rows: Array[float] = []
	var row := 20.0
	while row > -690.0:
		rows.append(row)
		row -= 0.7 if row > 14.0 else clampf(0.22 + maxf(0.0, -row) * 0.016, 0.22, 5.0)
	var tool := _surface()
	for z in rows:
		var e := 0.4 + absf(z) * 0.004
		for x in columns:
			var y := height(x, z)
			var normal := Vector3(
				height(x - e, z) - height(x + e, z), 2.0 * e, height(x, z - e) - height(x, z + e)
			).normalized()
			tool.set_color(_ground_color(x, z, y, normal.y))
			tool.set_normal(normal)
			tool.add_vertex(Vector3(x, y, z))
	var width := columns.size()
	for j in rows.size() - 1:
		for i in width - 1:
			var a := j * width + i
			for index: int in [a, a + 1, a + width, a + 1, a + width + 1, a + width]:
				tool.add_index(index)
	_add_mesh("Terrain", _with_front_faces(tool.commit()), _toon)


func _ground_color(x: float, z: float, y: float, up: float) -> Color:
	if z < -300.0 and y > 2.0:
		if y > 27.0 + 14.0 * _noise.get_noise_2d(x * 2.0, z):
			return Color.WHITE
		return Color("#5468ac") if _noise.get_noise_2d(x * 1.5, y * 3.0) >= 0.0 else Color("#6a7fc0")
	if y < -30.5 and z < -14.0:
		return Color("#f2d78a")
	if up < 0.74:
		return Color("#8d5a45") if _noise.get_noise_2d(x * 4.0, y * 9.0) >= 0.0 else Color("#b07a4e")
	if z > -14.0:
		return Color("#57b02f") if _noise.get_noise_2d(x * 9.0, z * 9.0) >= 0.05 else Color("#7ccb35")
	var shade := clampf(0.5 + 1.4 * _noise.get_noise_2d(x * 1.7, z * 1.7), 0.0, 1.0)
	return Color("#4fae3a").lerp(Color("#2f9a4a"), shade)


func _build_forest() -> void:
	var groups: Array[Dictionary] = []
	for index in 3:
		groups.append({"round": [], "tints": [], "pine": []})
	var placed := 0
	var tries := 0
	while placed < TREES and tries < TREE_TRIES:
		tries += 1
		var z := -18.0 - pow(_random.randf(), 1.5) * 330.0
		var x := _random.randf_range(-1.0, 1.0) * (60.0 + absf(z) * 0.95)
		var y := height(x, z)
		if y < -28.0 or _noise.get_noise_2d(x * 1.4 + 300.0, z * 1.4) < -0.12:
			continue
		if absf(height(x + 1.0, z) - y) + absf(height(x, z + 1.0) - y) > 1.7:
			continue
		if absf(x - 56.0) < 9.0 and z > -150.0 and z < -60.0:
			continue
		placed += 1
		var size := _random.randf_range(2.2, 3.8)
		var basis := Basis(Vector3.UP, _random.randf() * TAU)
		basis = basis.scaled(Vector3(size, size * _random.randf_range(0.9, 1.25), size))
		var spot := Transform3D(basis, Vector3(x, y - 0.3, z))
		var pine := _noise.get_noise_2d(x * 0.8, z * 0.8 + 90.0) + y * 0.012 > 0.0
		var tint := Color.WHITE
		if not pine:
			var value := _random.randf_range(0.88, 1.1)
			tint = Color(value * _random.randf_range(0.9, 1.15), value, value * 0.95)
		# Never visible: outside the widest view (20:9) from any camera position.
		if absf(x) > 12.0 + (42.0 - z) * 0.65:
			continue
		var group := groups[0 if z > NEAR_TREES_Z else (1 if z > SHADOW_TREES_Z else 2)]
		if pine:
			group["pine"].append(spot)
		else:
			group["round"].append(spot)
			group["tints"].append(tint)
	for index in 3:
		var casts := index < 2
		var group := groups[index]
		_add_multi("RoundTrees%d" % index, _round_tree(index > 0), group["round"], _inked(1.1), group["tints"], casts)
		_add_multi("Pines%d" % index, _pine(), group["pine"], _inked(1.1), [], casts)


func _build_meadow() -> void:
	var tuft := _surface()
	for k in 6:
		var angle := TAU * k / 6.0 + 0.3
		var out := Vector3(cos(angle), 0.0, sin(angle)) * 0.05
		var side := Vector3(-sin(angle), 0.0, cos(angle)) * 0.022
		var tip := out * 3.4 + Vector3(0.0, 0.23 + 0.07 * (k % 3), 0.0)
		for corner: Array in [[out - side, 0.92], [out + side, 0.92], [tip, 1.35]]:
			var light: float = corner[1]
			tuft.set_color(Color(light * 1.12, light * 1.12, light))
			tuft.set_normal(Vector3(-0.3, 0.9, 0.3).normalized())
			tuft.add_vertex(corner[0])
	var flower := _surface()
	for k in 5:
		var angle := TAU * k / 5.0
		_blob(
			flower, Vector3(cos(angle) * 0.055, 0.3, sin(angle) * 0.055),
			Vector3(0.045, 0.02, 0.045), Color.WHITE, 8, 0.0
		)
	var tuft_mesh := tuft.commit()
	var flower_mesh := _with_front_faces(flower.commit())
	# The first area is the approved picture; the second fills what a moving camera
	# sees. The wide area is at the edge of the view, so it is thinner, and it is cut
	# into tiles so that tiles outside the view are not drawn.
	var near := Rect2(-21.0, -5.2, 42.0, 17.2)
	var inner := Rect2(-13.0, -5.2, 26.0, 13.2)
	var plants := {"grass": [], "grass_colors": [], "flowers": [], "flower_colors": []}
	_scatter(plants, inner, Rect2(), 1.0)
	_scatter(plants, near, inner, 1.0)
	_add_plants("", plants, tuft_mesh, flower_mesh)
	for column in 6:
		for row in 2:
			var tile := Rect2(-36.0 + column * 12.0, -5.2 + row * 11.5, 12.0, 11.5)
			plants = {"grass": [], "grass_colors": [], "flowers": [], "flower_colors": []}
			_scatter(plants, tile, near, 0.45)
			_add_plants("Wide", plants, tuft_mesh, flower_mesh)


func _scatter(plants: Dictionary, area: Rect2, skip: Rect2, density: float) -> void:
	for i in int(15000.0 * density * area.get_area() / (26.0 * 13.2)):
		var x := _random.randf_range(area.position.x, area.end.x)
		var z := _random.randf_range(area.position.y, area.end.y)
		if skip.has_point(Vector2(x, z)):
			continue
		var y := height(x, z)
		if _noise.get_noise_2d(x * 9.0, z * 9.0) < -0.12 or y < -0.7:
			continue
		var size := _random.randf_range(0.55, 1.15)
		plants["grass"].append(_upright(Vector3(x, y, z), _random.randf() * TAU, size))
		plants["grass_colors"].append(
			[Color("#5cbf2c"), Color("#7fd233"), Color("#46ab33")][_random.randi() % 3]
		)
		if _random.randf() < 0.014 and z > -3.5:
			var turn := _random.randf() * TAU
			plants["flowers"].append(_upright(Vector3(x, y, z), turn, _random.randf_range(0.8, 1.2)))
			plants["flower_colors"].append(
				[Color("#ffffff"), Color("#ffd23c"), Color("#ff6fae")][_random.randi() % 3]
			)


func _add_plants(prefix: String, plants: Dictionary, tuft: Mesh, flower: Mesh) -> void:
	_add_multi(prefix + "Grass", tuft, plants["grass"], _shader_material("grass"), plants["grass_colors"], true)
	_add_multi(prefix + "Flowers", flower, plants["flowers"], _inked(1.0), plants["flower_colors"], true)


func _build_rocks() -> void:
	for rock: Vector3 in [
		Vector3(-7.4, -1.6, 1.25), Vector3(-8.6, 0.4, 0.8), Vector3(7.9, -2.0, 1.35),
		Vector3(6.9, -3.0, 0.7), Vector3(-1.2, -3.6, 0.5), Vector3(2.0, -3.9, 0.36),
		Vector3(9.2, 0.6, 0.6), Vector3(-5.9, -2.9, 0.55),
		# Beside the approved picture, seen since the camera moved back.
		Vector3(-19.5, 3.0, 1.5), Vector3(-21.0, 4.6, 0.8), Vector3(18.6, 5.0, 1.3),
		Vector3(29.0, -1.5, 1.6), Vector3(-15.0, 15.5, 1.1), Vector3(17.5, 14.5, 0.9),
	]:
		var center := Vector3(rock.x, 0.0, rock.y)
		var tool := _surface()
		_blob(tool, center, Vector3(1.15, 0.85, 1.0), Color("#a98f8a"), 10, 0.3, true)
		_blob(tool, center + Vector3(-0.05, 0.36, -0.03), Vector3(0.98, 0.56, 0.85), Color("#6cc338"), 14, 0.16)
		var ground := height(rock.x, rock.y)
		var instance := _add_mesh("Rock", _with_front_faces(tool.commit()), _inked(2.4))
		instance.transform = Transform3D(
			Basis().scaled(Vector3.ONE * rock.z), center * (1.0 - rock.z) + Vector3(0.0, ground, 0.0)
		)
		_add_obstacle(Vector3(rock.x, ground, rock.y), rock.z)


func _build_framing_trees() -> void:
	for tree: Vector3 in [
		Vector3(-10.6, -2.6, 2.7), Vector3(11.3, -2.2, 3.0),
		Vector3(-13.5, -4.0, 3.2), Vector3(14.6, -3.8, 3.0),
		# Beside the approved picture, seen since the camera moved back.
		Vector3(-23.5, -1.5, 3.1), Vector3(-28.0, 3.5, 2.8), Vector3(-35.0, -2.0, 3.3),
		Vector3(23.0, 0.5, 2.8), Vector3(33.0, -2.5, 3.2),
	]:
		var ground := height(tree.x, tree.y)
		var instance := _add_mesh("FramingTree", _framing_tree(), _inked(2.0))
		instance.transform = _upright(Vector3(tree.x, ground - 0.1, tree.y), tree.x, tree.z)
		_add_obstacle(Vector3(tree.x, ground, tree.y), tree.z * 0.2)


func _build_water() -> void:
	var plane := PlaneMesh.new()
	plane.size = Vector2(900.0, 330.0)
	var river := _shader_material("water")
	river.set_shader_parameter("a", Color("#12a5c9"))
	river.set_shader_parameter("b", Color("#25c4d6"))
	river.set_shader_parameter("c", Color("#b8f6f2"))
	var river_node := _add_mesh("River", plane, river)
	river_node.position = Vector3(0.0, -31.0, -185.0)
	river_node.add_to_group("prototype_water", true)
	var quad := QuadMesh.new()
	quad.size = Vector2(9.0, 36.0)
	var fall := _shader_material("water")
	fall.set_shader_parameter("fall", true)
	fall.set_shader_parameter("b", Color("#7fd9f2"))
	fall.set_shader_parameter("c", Color("#ffffff"))
	var fall_node := _add_mesh("Waterfall", quad, fall)
	fall_node.position = Vector3(56.0, -12.0, -96.0)
	fall_node.add_to_group("prototype_water", true)


func _build_lamps() -> void:
	var post := _surface()
	_cylinder(post, LAMP_HEIGHT - 0.35, 0.13, 0.09, Color("#7a4636"))
	_blob(post, Vector3(0.0, LAMP_HEIGHT + 0.4, 0.0), Vector3(0.42, 0.14, 0.42), Color("#4a3a6b"), 12, 0.0)
	var post_mesh := _with_front_faces(post.commit())
	var bulb := SphereMesh.new()
	bulb.radius = 0.3
	bulb.height = 0.7
	for spot in LAMP_SPOTS:
		var base := Vector3(spot.x, height(spot.x, spot.y), spot.y)
		_add_mesh("LampPost", post_mesh, _inked(2.0)).position = base
		var light := _add_mesh("LampBulb", bulb, null)
		light.position = base + Vector3(0.0, LAMP_HEIGHT, 0.0)
		# The bulb surrounds its own light, so it must not block it.
		light.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		light.add_to_group("prototype_lamps", true)
		_add_obstacle(base, 0.2)


func _round_tree(simple: bool) -> ArrayMesh:
	var tool := _surface()
	var detail := 8 if simple else 14
	var small := 8 if simple else 12
	_cylinder(tool, 1.2, 0.17, 0.12, Color("#8a4f35"))
	_blob(tool, Vector3(0.0, 1.75, 0.0), Vector3(0.95, 0.8, 0.95), Color("#3fae3c"), detail)
	_blob(tool, Vector3(0.6, 1.4, 0.25), Vector3(0.62, 0.5, 0.62), Color("#36a045"), small)
	_blob(tool, Vector3(-0.62, 1.45, 0.2), Vector3(0.6, 0.5, 0.6), Color("#4dbb3a"), small)
	_blob(tool, Vector3(-0.1, 2.3, 0.05), Vector3(0.62, 0.52, 0.62), Color("#62cb3c"), small)
	return _with_front_faces(tool.commit())


func _pine() -> ArrayMesh:
	var tool := _surface()
	_cylinder(tool, 0.8, 0.13, 0.1, Color("#7a4636"))
	for layer in 4:
		var y := 0.6 + layer * 0.55
		var radius := 0.85 - layer * 0.19
		tool.set_color(Color("#1f8f5a").lerp(Color("#33ab62"), layer / 3.0))
		for i in 10:
			var a := TAU * i / 10.0
			var b := TAU * (i + 1) / 10.0
			tool.set_normal(Vector3(cos((a + b) * 0.5), 0.45, sin((a + b) * 0.5)).normalized())
			tool.add_vertex(Vector3(cos(a) * radius, y, sin(a) * radius))
			tool.add_vertex(Vector3(0.0, y + 0.95, 0.0))
			tool.add_vertex(Vector3(cos(b) * radius, y, sin(b) * radius))
	return _with_front_faces(tool.commit())


func _framing_tree() -> ArrayMesh:
	var tool := _surface()
	_cylinder(tool, 1.6, 0.2, 0.13, Color("#8a4f35"))
	var greens: Array[Color] = [
		Color("#2f9a48"), Color("#3fae3c"), Color("#57bf3a"), Color("#74d03e"),
	]
	for i in 34:
		var angle := i * 2.399
		var u := i / 33.0
		var spread := sin(acos(1.0 - 1.75 * u)) * 0.95
		var size := 0.42 + 0.12 * _noise.get_noise_1d(i * 77.0)
		var center := Vector3(cos(angle) * spread, 1.8 - 0.72 * (1.0 - 1.75 * u), sin(angle) * spread)
		_blob(tool, center, Vector3(size, size * 0.8, size), greens[clampi(int(u * 4.0), 0, 3)], 30, 0.07)
	return _with_front_faces(tool.commit())


func _blob(
	tool: SurfaceTool, center: Vector3, radius: Vector3, color: Color,
	segments := 14, bump := 0.12, flat := false
) -> void:
	var half := floori(segments / 2.0)
	var points: Array[PackedVector3Array] = []
	for j in half + 1:
		var ring := PackedVector3Array()
		for i in segments + 1:
			var theta := PI * j / half
			var phi := TAU * (i % segments) / segments
			var out := Vector3(sin(theta) * cos(phi), cos(theta), sin(theta) * sin(phi))
			var swell := 1.0 + bump * 2.0 * _noise.get_noise_3dv(out * 130.0 + center * 40.0)
			ring.append(center + out * radius * swell)
		points.append(ring)
	tool.set_color(color)
	for j in half:
		for i in segments:
			var p: Array[Vector3] = [
				points[j][i], points[j][i + 1], points[j + 1][i + 1], points[j + 1][i],
			]
			var face := (p[2] - p[0]).cross(p[1] - p[3]).normalized()
			if face.dot((p[0] + p[2]) * 0.5 - center) < 0.0:
				face = -face
			for q: int in [0, 1, 2, 0, 2, 3]:
				tool.set_normal(face if flat else ((p[q] - center) / radius).normalized())
				tool.add_vertex(p[q])


func _cylinder(tool: SurfaceTool, top: float, bottom_radius: float, top_radius: float, color: Color) -> void:
	tool.set_color(color)
	for i in 8:
		var a := Vector3(cos(TAU * i / 8.0), 0.0, sin(TAU * i / 8.0))
		var b := Vector3(cos(TAU * (i + 1) / 8.0), 0.0, sin(TAU * (i + 1) / 8.0))
		var up := Vector3.UP * top
		var corners: Array[Vector3] = [
			a * bottom_radius, b * bottom_radius, b * top_radius + up, a * top_radius + up,
		]
		var normals: Array[Vector3] = [a, b, b, a]
		for q: int in [0, 2, 1, 0, 3, 2]:
			tool.set_normal(normals[q])
			tool.add_vertex(corners[q])


## Godot front faces are clockwise: turn triangles that disagree with their normals.
func _with_front_faces(source: ArrayMesh) -> ArrayMesh:
	var arrays := source.surface_get_arrays(0)
	var vertices: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
	var normals: PackedVector3Array = arrays[Mesh.ARRAY_NORMAL]
	var indices := PackedInt32Array(range(vertices.size()))
	if arrays[Mesh.ARRAY_INDEX] != null:
		indices = arrays[Mesh.ARRAY_INDEX]
	for i in range(0, indices.size(), 3):
		var a := vertices[indices[i]]
		var face := (vertices[indices[i + 1]] - a).cross(vertices[indices[i + 2]] - a)
		if face.dot(normals[indices[i]]) > 0.0:
			var swap := indices[i + 1]
			indices[i + 1] = indices[i + 2]
			indices[i + 2] = swap
	arrays[Mesh.ARRAY_INDEX] = indices
	var mesh := ArrayMesh.new()
	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
	return mesh


func _surface() -> SurfaceTool:
	var tool := SurfaceTool.new()
	tool.begin(Mesh.PRIMITIVE_TRIANGLES)
	return tool


func _upright(spot: Vector3, turn: float, size: float) -> Transform3D:
	return Transform3D(Basis(Vector3.UP, turn).scaled(Vector3.ONE * size), spot)


func _shader_material(shader: String) -> ShaderMaterial:
	var material := ShaderMaterial.new()
	material.shader = load(SHADERS + shader + ".gdshader")
	return material


func _inked(pixels: float) -> ShaderMaterial:
	var material: ShaderMaterial = _toon.duplicate()
	var ink := _shader_material("ink")
	ink.set_shader_parameter("px", pixels)
	material.next_pass = ink
	return material


func _add_mesh(node_name: String, mesh: Mesh, material: Material) -> MeshInstance3D:
	var instance := MeshInstance3D.new()
	instance.mesh = mesh
	instance.material_override = material
	_add(node_name, instance)
	return instance


func _add_multi(
	node_name: String, mesh: Mesh, spots: Array, material: Material, colors: Array, casts: bool
) -> void:
	if spots.is_empty():
		return
	var multi := MultiMesh.new()
	multi.transform_format = MultiMesh.TRANSFORM_3D
	multi.use_colors = not colors.is_empty()
	multi.mesh = mesh
	multi.instance_count = spots.size()
	for i in spots.size():
		multi.set_instance_transform(i, spots[i])
		if multi.use_colors:
			multi.set_instance_color(i, colors[i])
	var instance := MultiMeshInstance3D.new()
	instance.multimesh = multi
	instance.material_override = material
	if not casts:
		instance.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	_add(node_name, instance)
	print("%s: %d" % [node_name, spots.size()])


func _add_obstacle(base: Vector3, radius: float) -> void:
	var shape := CylinderShape3D.new()
	shape.radius = radius
	shape.height = 4.0
	var collision := CollisionShape3D.new()
	collision.shape = shape
	collision.position.y = 1.5
	var body := StaticBody3D.new()
	body.position = base
	_add("Obstacle", body)
	body.add_child(collision)
	collision.owner = _root


func _add(node_name: String, node: Node) -> void:
	node.name = node_name
	_root.add_child(node, true)
	node.owner = _root
