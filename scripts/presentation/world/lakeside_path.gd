class_name LakesidePath
extends ToonProps
## The demo area: the clearing with the professor in the west, then a path along the lake with
## tall grass, ending below a cliff with a waterfall. The west half follows the reference picture.

const ENCOUNTER_ID := "encounter.lakeside_path"
const WEST := -9.2
const EAST := 33.0
const WALK_AREA := Rect2(WEST, -2.7, EAST - WEST, 10.6)
const LAKE_Y := -1.6
const FAR_SHORE_Z := -16.5
## Tall grass, where wild creatures appear.
const TALL_GRASS: Array[Rect2] = [
	Rect2(11.5, -0.4, 5.5, 3.6), Rect2(16.0, 4.6, 5.0, 2.8), Rect2(22.5, -1.6, 6.5, 4.4),
]


func _ready() -> void:
	_random.seed = 20261228
	_make_materials()
	_build_ground()
	_build_lake()
	_build_props()
	_build_tall_grass()
	_build_bushes()
	_build_far_shore()
	_build_cliff()
	_build_limits()


static func in_tall_grass(place: Vector2) -> bool:
	return TALL_GRASS.any(func(patch: Rect2) -> bool: return patch.has_point(place))


# --- ground and water --------------------------------------------------------

## Back rim of the lawn, slightly wavy.
static func rim(x: float) -> float:
	return -3.6 - 0.35 * sin(x * 0.42 + 0.6)


static func _ground_height(x: float, z: float) -> float:
	return -2.6 * smoothstep(0.0, 1.5, rim(x) - z)


func _build_ground() -> void:
	var tool := SurfaceTool.new()
	tool.begin(Mesh.PRIMITIVE_TRIANGLES)
	var columns := 190
	var rows := 90
	for j in rows + 1:
		for i in columns + 1:
			var x := lerpf(WEST - 11.0, EAST + 11.0, float(i) / columns)
			var z := lerpf(13.0, -8.0, float(j) / rows)
			var e := 0.05
			tool.set_normal(Vector3(
				_ground_height(x - e, z) - _ground_height(x + e, z), 2.0 * e,
				_ground_height(x, z - e) - _ground_height(x, z + e)
			).normalized())
			tool.add_vertex(Vector3(x, _ground_height(x, z), z))
	for j in rows:
		for i in columns:
			var a := j * (columns + 1) + i
			for index: int in [a, a + 1, a + columns + 1, a + 1, a + columns + 2, a + columns + 1]:
				tool.add_index(index)
	var ground := MeshInstance3D.new()
	ground.name = "Ground"
	ground.mesh = _outward(tool)
	var material := ShaderMaterial.new()
	material.shader = load(SHADERS + "ground.gdshader")
	ground.material_override = material
	add_child(ground)

	# Short tufts: a fringe on the rim and a few on the lawn.
	var spots: Array[Transform3D] = []
	var x := WEST - 7.0
	while x < EAST + 7.0:
		spots.append(_tuft_place(x, rim(x) - _random.randf_range(-0.12, 0.12), _random.randf_range(0.7, 1.15)))
		x += _random.randf_range(0.10, 0.22)
	for i in 110:
		spots.append(_tuft_place(
			_random.randf_range(WEST - 1.0, EAST + 1.0), _random.randf_range(-2.8, 7.5), _random.randf_range(0.45, 0.7)
		))
	_scatter("GrassTufts", _tuft_mesh(), "tuft", spots)


func _build_lake() -> void:
	var lake := MeshInstance3D.new()
	lake.name = "Lake"
	var plane := PlaneMesh.new()
	plane.size = Vector2(150.0, 40.0)
	lake.mesh = plane
	lake.position = Vector3(EAST * 0.5, LAKE_Y, -22.0)
	var material := ShaderMaterial.new()
	material.shader = load(SHADERS + "water.gdshader")
	lake.material_override = material
	add_child(lake)


# --- props -------------------------------------------------------------------

func _build_props() -> void:
	# x, z, size, mirrored
	for tree: Vector4 in [
		Vector4(-7.85, 0.0, 0.88, 0), Vector4(-4.5, -2.0, 0.72, 1), Vector4(6.2, -1.3, 0.7, 0),
		Vector4(-12.1, -2.1, 0.9, 1), Vector4(-13.0, 3.6, 0.95, 0), Vector4(9.6, -2.3, 0.76, 1),
		Vector4(19.3, -2.0, 0.85, 0), Vector4(20.9, 2.0, 0.8, 1), Vector4(31.0, -1.8, 0.8, 0),
		Vector4(37.0, 0.4, 0.95, 1), Vector4(36.4, 5.2, 0.9, 0),
	]:
		_tree(Vector3(tree.x, 0.0, tree.y), tree.z, tree.w > 0.0)
	# Only the shadow of this one is drawn: a tree standing just outside the picture.
	var outside := _tree(Vector3(7.3, 0.0, 9.7), 0.8, false)
	for part: MeshInstance3D in outside.find_children("*", "MeshInstance3D", true, false):
		part.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_SHADOWS_ONLY

	# x, z of the front edge, radius, height factor
	for rock: Vector4 in [
		Vector4(-7.2, 2.3, 1.05, 0.95), Vector4(-2.8, -0.4, 1.25, 0.95), Vector4(4.5, -0.6, 0.9, 0.95),
		Vector4(8.3, 3.6, 1.3, 1.0), Vector4(2.9, 9.6, 1.4, 1.05), Vector4(14.6, -1.8, 0.8, 0.9),
		Vector4(24.0, 6.0, 1.1, 0.95), Vector4(31.2, 4.6, 1.3, 1.0),
	]:
		_rock(Vector3(rock.x, 0.0, rock.y), rock.z, rock.w)

	for lamp: Vector3 in [
		Vector3(-5.1, 0.8, 1.0), Vector3(-0.6, -2.2, 0.7), Vector3(3.3, -1.2, 0.68), Vector3(6.1, 1.0, 0.93),
		Vector3(10.6, 4.2, 0.95), Vector3(21.9, 3.9, 0.95), Vector3(29.8, 0.6, 0.9),
	]:
		_lamp(Vector3(lamp.x, 0.0, lamp.y), lamp.z)

	_flowers(-6.0, 0.2, 4, 0.55, MAGENTA)
	_flowers(-2.9, 0.3, 4, 0.5, CORAL)
	_flowers(-3.7, 1.8, 3, 0.55, WHITE)
	_flowers(-7.8, 2.8, 3, 0.45, YELLOW)
	_flowers(-5.3, 7.1, 5, 0.95, WHITE)
	_flowers(-3.9, 6.1, 5, 0.85, PINK)
	_flowers(1.4, 7.6, 5, 0.95, PURPLE)
	_flowers(4.7, 1.9, 5, 0.65, WHITE)
	_flowers(5.5, 0.2, 3, 0.45, PINK)
	_flowers(6.4, 4.8, 3, 0.5, PINK)
	_flowers(7.2, 5.8, 4, 0.5, YELLOW)
	_flowers(9.4, 0.4, 3, 0.45, CORAL)
	_flowers(12.8, 6.7, 5, 0.8, MAGENTA)
	_flowers(18.4, 1.0, 4, 0.6, YELLOW)
	_flowers(20.6, -1.0, 3, 0.5, WHITE)
	_flowers(22.6, 7.4, 5, 0.8, PURPLE)
	_flowers(27.4, 5.0, 5, 0.75, PINK)
	_flowers(30.2, 2.6, 4, 0.6, WHITE)


## Rows of blades, thick enough to hide the boots of whoever walks through.
func _build_tall_grass() -> void:
	for patch in TALL_GRASS:
		var spots: Array[Transform3D] = []
		var z := patch.position.y
		while z <= patch.end.y:
			var x := patch.position.x
			while x <= patch.end.x:
				var spot := _tuft_place(
					x + _random.randf_range(-0.12, 0.12), z + _random.randf_range(-0.1, 0.1), _random.randf_range(2.8, 4.2)
				)
				# Rounded corners look less like a carpet.
				var half := patch.size * 0.5
				if ((Vector2(spot.origin.x, spot.origin.z) - patch.get_center()) / half).length() < 1.24:
					spots.append(spot)
				x += 0.3
			z += 0.36
		_scatter("TallGrass", _tuft_mesh(), "tall_grass", spots)


# --- background --------------------------------------------------------------

func _build_bushes() -> void:
	var x := EAST - 21.0
	while x < EAST + 9.0:
		_bush(Vector3(x, -0.9, _random.randf_range(-4.9, -4.4)), _random.randf_range(0.95, 1.25))
		_bush(Vector3(x + 0.6, -1.4, _random.randf_range(-6.9, -6.2)), _random.randf_range(1.2, 1.4))
		x += _random.randf_range(1.3, 1.8)
	_bush(Vector3(-10.5, -0.9, -4.2), 0.9)


func _bush(place: Vector3, size: float) -> void:
	var bush := _group("Bush", place)
	var balls: Array[Vector4] = []
	for i in 6:
		var angle := TAU * i / 6.0 + _random.randf_range(-0.4, 0.4)
		balls.append(Vector4(cos(angle) * 0.62, _random.randf_range(-0.1, 0.35), sin(angle) * 0.5, _random.randf_range(0.5, 0.66)))
	balls.append(Vector4(0.0, 0.62, 0.0, 0.7))
	var leaves := _mesh(bush, _cluster(balls, 0.92, 20), "leaf_back", "ink_thin", false)
	leaves.scale = Vector3.ONE * size


func _build_far_shore() -> void:
	var shore := _group("FarShore", Vector3.ZERO)
	var edge := FAR_SHORE_Z
	var bank := BoxMesh.new()
	bank.size = Vector3(150.0, 2.0, 50.0)
	var ground := _mesh(shore, bank, "cliff_grass", "", false)
	ground.position = Vector3(EAST * 0.5, LAKE_Y - 0.75, edge - 25.0)
	var crown: Array[Vector4] = [
		Vector4(-0.8, 1.7, 0.2, 0.85), Vector4(0.1, 1.5, 0.55, 0.85), Vector4(0.9, 1.75, 0.2, 0.8),
		Vector4(-0.5, 2.5, 0.2, 0.95), Vector4(0.5, 2.55, 0.25, 0.95), Vector4(0.0, 3.2, 0.0, 0.85),
	]
	var crowns: Array[Transform3D] = []
	var trunks: Array[Transform3D] = []
	for row in 7:
		var x := WEST - 16.0 + row * 0.5
		while x < EAST - 4.0:
			var size := _random.randf_range(0.62, 0.8)
			var place := Vector3(x + _random.randf_range(-0.3, 0.3), LAKE_Y + 0.2 + row * 0.3, edge - 1.0 - row * 1.15 + _random.randf_range(-0.4, 0.4))
			var turned := Transform3D(Basis(Vector3.UP, _random.randf() * TAU).scaled(Vector3.ONE * size), place)
			crowns.append(turned)
			trunks.append(turned)
			x += _random.randf_range(1.15, 1.55)
	_scatter("FarCrowns", _cluster(crown, 0.92, 16), "leaf_far", crowns)
	_scatter("FarTrunks", _tube([Vector3(0, -0.3, 0), Vector3(0, 2.2, 0)], [0.27, 0.2], 8), "trunk_far", trunks)


func _build_cliff() -> void:
	var cliff := _group("Cliff", Vector3(EAST - 7.0, LAKE_Y, FAR_SHORE_Z + 2.0))
	var tool := SurfaceTool.new()
	tool.begin(Mesh.PRIMITIVE_TRIANGLES)
	var width := 30.0
	var height := 9.0
	var columns := 30
	var depths: Array[float] = []
	for i in columns + 1:
		depths.append(_random.randf_range(0.0, 1.0) if i % 2 == 0 else _random.randf_range(0.5, 1.5))
	for i in columns:
		var x0 := width * i / columns
		var x1 := width * (i + 1) / columns
		var a := Vector3(x0, -0.5, depths[i])
		var b := Vector3(x1, -0.5, depths[i + 1])
		var lean := Vector3(0.0, height, -1.2)
		var normal := (b - a).cross(Vector3.DOWN).normalized()
		normal = normal if normal.z > 0.0 else -normal
		tool.set_normal((normal + Vector3.UP * 0.12).normalized())
		for point: Vector3 in [a, b, a + lean, b, b + lean, a + lean]:
			tool.add_vertex(point)
	tool.index()
	_mesh(cliff, _outward(tool), "cliff", "", false)
	var side := BoxMesh.new()
	side.size = Vector3(width, height, 8.0)
	_mesh(cliff, side, "cliff", "", false).position = Vector3(width * 0.5 + 0.3, height * 0.5 - 0.6, -4.6)
	var top := BoxMesh.new()
	top.size = Vector3(width + 0.4, 0.5, 9.0)
	_mesh(cliff, top, "cliff_grass", "", false).position = Vector3(width * 0.5, height - 0.3, -5.2)

	var fall := MeshInstance3D.new()
	fall.name = "Waterfall"
	var sheet := PlaneMesh.new()
	sheet.orientation = PlaneMesh.FACE_Z
	sheet.size = Vector2(2.3, height + 0.6)
	fall.mesh = sheet
	fall.rotation.x = -0.13
	fall.position = Vector3(7.5, height * 0.5, 1.75)
	var material := ShaderMaterial.new()
	material.shader = load(SHADERS + "water.gdshader")
	material.set_shader_parameter("fall", true)
	fall.material_override = material
	fall.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	cliff.add_child(fall)


# --- limits ------------------------------------------------------------------

## Invisible walls around the walkable clearing.
func _build_limits() -> void:
	var limits := StaticBody3D.new()
	limits.name = "Limits"
	add_child(limits)
	var area := WALK_AREA
	var middle := area.get_center()
	for wall: Array in [
		[Vector3(middle.x, 1, area.position.y - 0.5), Vector3(area.size.x + 2, 2, 1)],
		[Vector3(middle.x, 1, area.end.y + 0.5), Vector3(area.size.x + 2, 2, 1)],
		[Vector3(area.position.x - 0.5, 1, middle.y), Vector3(1, 2, area.size.y + 2)],
		[Vector3(area.end.x + 0.5, 1, middle.y), Vector3(1, 2, area.size.y + 2)],
	]:
		var shape := CollisionShape3D.new()
		var box := BoxShape3D.new()
		box.size = wall[1]
		shape.shape = box
		shape.position = wall[0]
		limits.add_child(shape)
