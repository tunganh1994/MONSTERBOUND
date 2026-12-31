class_name StandingFigure
extends MeshInstance3D
## A person who stands and talks. The whole drawing stays as the artist made it and is only bent
## a little: breathing, wind in hair and clothes, a swinging prop. Eyelids and mouths are laid over it.
## The rig file is written by tools/characters/build_standing_figure.py. Origin between the feet.

const SCHEMA_VERSION := 2
const SHADER := preload("res://shaders/world/standing_figure.gdshader")
## Distance of the overlays from the drawing, in metres.
const LAYER_GAP := 0.002
const BLINK_TIME := 0.2
const MOUTHS: Array[String] = ["mouth_open_small", "mouth_open_wide", "mouth_closed", "mouth_round", "mouth_open_small", "mouth_closed"]
const MOUTH_RATE := 8.0
const LETTERS_PER_SECOND := 18.0

## Name -> number of the overlay in the shader.
var _overlays := {}
## Slot -> name of the visible overlay, "" for the drawing itself.
var _shown := {}
var _time := 0.0
var _next_blink := 2.0
var _talk_left := 0.0
## 0 to 1: how far he has got into talking.
var _lift := 0.0
var _material := ShaderMaterial.new()


## pitch is the downward angle of the camera; the card is stretched to cancel its effect.
static func create(rig_path: String, height: float, pitch_degrees: float) -> StandingFigure:
	var rig: Variant = JSON.parse_string(FileAccess.get_file_as_string(rig_path)) if FileAccess.file_exists(rig_path) else null
	if not rig is Dictionary or int(rig.get("schema_version", 0)) != SCHEMA_VERSION:
		push_error("Unusable rig file: " + rig_path)
		return null
	var figure := StandingFigure.new()
	figure._setup(rig, load(rig_path.get_base_dir().path_join(rig["atlas"])), height)
	figure.scale.y = 1.0 / cos(deg_to_rad(pitch_degrees))
	return figure


func _setup(rig: Dictionary, atlas: Texture2D, height: float) -> void:
	var origin := Vector2(rig["origin_x"], rig["baseline_y"])
	var pivot := Vector2(rig["prop_pivot"][0], rig["prop_pivot"][1])
	var metres_per_pixel := height / float(rig["figure_px"])
	_material.shader = SHADER
	_material.set_shader_parameter("atlas", atlas)
	_material.set_shader_parameter("metres_per_pixel", metres_per_pixel)
	_material.set_shader_parameter("prop_pivot", Vector2(pivot.x - origin.x, origin.y - pivot.y))
	_material.set_shader_parameter("chest_height", float(rig["figure_px"]) * 0.5)
	material_override = _material
	mesh = _build_mesh(rig["parts"], origin, metres_per_pixel, atlas.get_size())
	cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	# Room for the movement, so that the figure is never culled while a part is on screen.
	custom_aabb = AABB(Vector3(-height * 0.5, -0.1, -0.1), Vector3(height, height * 1.1, 0.3))
	# The world stands still during a conversation, but the speaker must keep moving.
	process_mode = Node.PROCESS_MODE_ALWAYS


func _build_mesh(parts: Array, origin: Vector2, metres_per_pixel: float, atlas_size: Vector2) -> ArrayMesh:
	var tool := SurfaceTool.new()
	tool.begin(Mesh.PRIMITIVE_TRIANGLES)
	var first := 0
	for number in parts.size():
		var part: Dictionary = parts[number]
		if part["slot"] != "":
			_overlays[part["name"]] = number
			_shown[part["slot"]] = ""
		var at := Rect2(part["at"][0], part["at"][1], part["at"][2], part["at"][3])
		var region := Rect2(part["region"][0], part["region"][1], part["region"][2], part["region"][3])
		var columns := int(part["grid"][0])
		var rows := int(part["grid"][1])
		var weights: Array = part["weights"]
		for i in (columns + 1) * (rows + 1):
			var share := Vector2(float(i % (columns + 1)) / columns, float(i / (columns + 1)) / rows)
			var place := at.position + share * at.size - origin
			tool.set_uv((region.position + share * region.size) / atlas_size)
			tool.set_uv2(Vector2(number, 0.0))
			tool.set_color(Color8(weights[i * 4], weights[i * 4 + 1], weights[i * 4 + 2], weights[i * 4 + 3]))
			tool.add_vertex(Vector3(place.x * metres_per_pixel, -place.y * metres_per_pixel, LAYER_GAP if number > 0 else 0.0))
		for row in rows:
			for column in columns:
				var corner := first + row * (columns + 1) + column
				for index: int in [0, 1, columns + 2, 0, columns + 2, columns + 1]:
					tool.add_index(corner + index)
		first += (columns + 1) * (rows + 1)
	return tool.commit()


## Moves the mouth, the head and the raised hand for as long as the text takes to say.
func talk(text: String) -> void:
	_talk_left = maxf(1.0, text.length() / LETTERS_PER_SECOND)


func hush() -> void:
	_talk_left = 0.0


func is_talking() -> bool:
	return _talk_left > 0.0


func shown(slot: String) -> String:
	return _shown.get(slot, "")


func _process(delta: float) -> void:
	_time += delta
	_talk_left = maxf(0.0, _talk_left - delta)
	_lift = move_toward(_lift, 1.0 if is_talking() else 0.0, delta * 3.0)
	_material.set_shader_parameter("time", _time)
	_material.set_shader_parameter("talk", smoothstep(0.0, 1.0, _lift))
	_show("mouth", MOUTHS[int(_time * MOUTH_RATE) % MOUTHS.size()] if is_talking() else "")
	_show("eyes", _eyes())


func _show(slot: String, overlay: String) -> void:
	_shown[slot] = overlay
	_material.set_shader_parameter(slot, float(_overlays.get(overlay, 0)))


func _eyes() -> String:
	var since := _time - _next_blink
	if since < 0.0:
		return ""
	if since > BLINK_TIME:
		_next_blink = _time + randf_range(1.8, 4.5)
		return ""
	return "eyes_closed" if absf(since - BLINK_TIME * 0.5) < BLINK_TIME * 0.25 else "eyes_half"
