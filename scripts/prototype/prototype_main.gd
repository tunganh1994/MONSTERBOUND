extends Node3D
## M0.2 graphics test scene: cel-shaded 3D valley, drawn 2D characters,
## Day/Night, three DOF levels and three ways to draw sprite edges.
## Measurement code only, not a base for gameplay.
##
## Command line, after "--":
##   --lighting=day|night
##   --dof=off|low|high
##   --sprites=scissor|hash|prepass
##   --player=<x>,<z>         start position
##   --screenshot=<path>      save one picture, then quit
##   --benchmark              measure all lighting and DOF pairs, then quit
##   --runs=, --warmup=, --measure=   runs per pair, and seconds
##   --output=<folder>        where the CSV files go

## Official framing (G25): 28 degrees down, the hero fills about 27% of the screen height.
## Replaces framing B (1.8x, 22 degrees, 15%), so older measurements cannot be compared.
const CAMERA_NAME := "g25"
const HERO_NAME := "aris_2d"
const CAMERA_DISTANCE := 33.4
const CAMERA_PITCH_DEGREES := 28.0
const CAMERA_LOOK_HEIGHT := 2.0
## Blur, fog and shadows were tuned at this distance and move back with the camera.
const TUNED_DISTANCE := 24.07
const CAMERA_SIDE_LIMIT := 4.0
const DEFAULT_RUNS := 3
const ENDURANCE_SECONDS := 1200.0
const ENDURANCE_FPS := 60
const SCREENSHOT_DELAY_FRAMES := 30
const LIGHTING_NAMES: Array[String] = ["day", "night"]
const DOF_NAMES: Array[String] = ["off", "low", "high"]
const SPRITE_NAMES: Array[String] = ["scissor", "hash", "prepass"]

var _dof: PrototypeDof
var _sprites: Array[PrototypeSprite] = []
var _benchmark := PrototypeBenchmark.new()
var _runs := DEFAULT_RUNS
var _camera_offset := Vector3.ZERO
var _sprite_method := PrototypeSprite.Method.SCISSOR

@onready var _camera: Camera3D = $Camera3D
@onready var _lighting: PrototypeLighting = $Lighting
@onready var _player: PrototypePlayer = $Player
@onready var _safe_area: MarginContainer = $UI/SafeArea
@onready var _lighting_button: Button = $UI/SafeArea/Buttons/LightingButton
@onready var _dof_button: Button = $UI/SafeArea/Buttons/DofButton
@onready var _measure_button: Button = $UI/SafeArea/Buttons/MeasureButton
@onready var _endurance_button: Button = $UI/SafeArea/Buttons/EnduranceButton
@onready var _sprite_button: Button = $UI/SafeArea/Buttons/SpriteButton


func _ready() -> void:
	var options := _command_line_options()
	if options.has("player"):
		var spot := options["player"].split_floats(",")
		_player.position = Vector3(spot[0], PrototypeValley.height(spot[0], spot[1]), spot[1])
	for character: PrototypeSprite in $Characters.get_children():
		character.position.y = PrototypeValley.height(character.position.x, character.position.z)
		_sprites.append(character)
	_sprites.append($Player/Sprite)
	_dof = PrototypeDof.new(_camera)
	_lighting.setup(
		get_tree().get_nodes_in_group("prototype_lamps"),
		get_tree().get_nodes_in_group("prototype_water")
	)

	_lighting_button.pressed.connect(func() -> void: set_lighting((_lighting.mode + 1) % 2))
	_dof_button.pressed.connect(func() -> void: set_dof((_dof.level + 1) % 3))
	_sprite_button.pressed.connect(func() -> void: set_sprite_method((_sprite_method + 1) % 3))
	_measure_button.pressed.connect(_measure_current)
	_endurance_button.pressed.connect(_measure_endurance)
	_place_camera()
	set_lighting(maxi(0, LIGHTING_NAMES.find(options.get("lighting", "day"))))
	set_dof(maxi(0, DOF_NAMES.find(options.get("dof", "low"))))
	set_sprite_method(maxi(0, SPRITE_NAMES.find(options.get("sprites", "scissor"))))

	get_viewport().size_changed.connect(_update_safe_area)
	_update_safe_area()
	_follow_player(1.0)
	add_child(_benchmark)
	_benchmark.warmup_seconds = float(options.get("warmup", "30"))
	_benchmark.measure_seconds = float(options.get("measure", "60"))
	_benchmark.folder = options.get("output", _benchmark.folder)
	_runs = int(options.get("runs", str(DEFAULT_RUNS)))
	if options.has("benchmark"):
		_measure_all()
	elif options.has("screenshot"):
		_save_screenshot(options["screenshot"])


func _process(delta: float) -> void:
	if _benchmark.is_running():
		_camera.position = _camera_offset + Vector3(_benchmark.camera_x(), 0.0, 0.0)
		_player.walk_on_the_spot(_benchmark.elapsed())
		return
	_follow_player(1.0 - exp(-6.0 * delta))


func set_lighting(mode: PrototypeLighting.Mode) -> void:
	_lighting.apply(mode)
	for sprite in _sprites:
		sprite.set_tint(_lighting.sprite_tint)
	_lighting_button.text = "Light: %s" % LIGHTING_NAMES[mode]


func _place_camera() -> void:
	var pitch := deg_to_rad(CAMERA_PITCH_DEGREES)
	_camera_offset = Vector3(
		0.0, CAMERA_LOOK_HEIGHT + CAMERA_DISTANCE * sin(pitch), CAMERA_DISTANCE * cos(pitch)
	)
	_camera.rotation.x = -pitch
	_dof.set_extra_distance(CAMERA_DISTANCE - TUNED_DISTANCE)
	_lighting.set_extra_distance(CAMERA_DISTANCE - TUNED_DISTANCE)
	_follow_player(1.0)


func set_dof(level: PrototypeDof.Level) -> void:
	_dof.apply(level)
	_dof_button.text = "DOF: %s" % DOF_NAMES[level]


func set_sprite_method(method: PrototypeSprite.Method) -> void:
	_sprite_method = method
	for sprite in _sprites:
		sprite.set_method(method)
	_sprite_button.text = "Sprites: %s" % SPRITE_NAMES[method]


## The valley is only built for views near its middle, so the camera stays there.
func _follow_player(weight: float) -> void:
	var target := _camera_offset
	target.x = clampf(_player.position.x, -CAMERA_SIDE_LIMIT, CAMERA_SIDE_LIMIT)
	_camera.position = _camera.position.lerp(target, weight)


## Measures what the buttons show now. On a phone this leaves time to cool down
## before the next configuration.
func _measure_current(button := _measure_button) -> void:
	var idle_text := button.text
	for other: Button in _lighting_button.get_parent().get_children():
		other.disabled = true
	_player.set_physics_process(false)
	for run in range(1, _runs + 1):
		button.text = "Run %d/%d" % [run, _runs]
		var summary := await _benchmark.run({
			"lighting": LIGHTING_NAMES[_lighting.mode],
			"camera": CAMERA_NAME,
			"hero": HERO_NAME,
			"dof": DOF_NAMES[_dof.level],
			"sprites": SPRITE_NAMES[_sprite_method],
			"run": run,
		})
		print("%s %s run %d: %.1f FPS" % [
			summary["lighting"], summary["dof"], run, summary["avg_fps"],
		])
	_player.set_physics_process(true)
	button.text = idle_text
	for other: Button in _lighting_button.get_parent().get_children():
		other.disabled = false


## Test 2 of the M0.2 plan: 20 minutes at the heaviest setting, capped at 60 FPS.
func _measure_endurance() -> void:
	set_lighting(PrototypeLighting.Mode.NIGHT)
	set_dof(PrototypeDof.Level.HIGH)
	set_sprite_method(PrototypeSprite.Method.SCISSOR)
	var normal := [_runs, _benchmark.warmup_seconds, _benchmark.measure_seconds]
	_runs = 1
	_benchmark.warmup_seconds = 0.0
	_benchmark.measure_seconds = ENDURANCE_SECONDS
	_benchmark.fps_cap = ENDURANCE_FPS
	await _measure_current(_endurance_button)
	_benchmark.fps_cap = 0
	_runs = normal[0]
	_benchmark.warmup_seconds = normal[1]
	_benchmark.measure_seconds = normal[2]


func _measure_all() -> void:
	for mode: PrototypeLighting.Mode in PrototypeLighting.Mode.values():
		for level: PrototypeDof.Level in PrototypeDof.Level.values():
			set_lighting(mode)
			set_dof(level)
			await _measure_current()
	get_tree().quit()


func _update_safe_area() -> void:
	var window := Vector2(DisplayServer.window_get_size())
	var safe := Rect2(DisplayServer.get_display_safe_area())
	var origin := Vector2(DisplayServer.window_get_position())
	if window.x <= 0.0 or window.y <= 0.0:
		return
	var to_ui := get_viewport().get_visible_rect().size / window
	var left_top := (safe.position - origin).max(Vector2.ZERO) * to_ui
	var right_bottom := (origin + window - safe.end).max(Vector2.ZERO) * to_ui
	_safe_area.add_theme_constant_override("margin_left", int(left_top.x) + 16)
	_safe_area.add_theme_constant_override("margin_top", int(left_top.y) + 16)
	_safe_area.add_theme_constant_override("margin_right", int(right_bottom.x) + 16)
	_safe_area.add_theme_constant_override("margin_bottom", int(right_bottom.y) + 16)


func _command_line_options() -> Dictionary[String, String]:
	var options: Dictionary[String, String] = {}
	for argument in OS.get_cmdline_user_args():
		var parts := argument.trim_prefix("--").split("=", true, 1)
		options[parts[0]] = parts[1] if parts.size() > 1 else ""
	return options


func _save_screenshot(path: String) -> void:
	_safe_area.hide()
	for frame in SCREENSHOT_DELAY_FRAMES:
		await RenderingServer.frame_post_draw
	var error := get_viewport().get_texture().get_image().save_png(path)
	print("Screenshot %s: %s" % [path, error_string(error)])
	print("Camera %s: hero fills %.1f%% of the screen height" % [
		CAMERA_NAME, 100.0 * _hero_screen_share(),
	])
	get_tree().quit(0 if error == OK else 1)


## Height of the drawn hero, without the empty border of the picture.
func _hero_screen_share() -> float:
	var sprite: PrototypeSprite = $Player/Sprite
	var picture := sprite.texture.get_image()
	if picture.is_compressed():
		picture.decompress()
	var cell := sprite.cell_size()
	var drawn := picture.get_region(Rect2i(Vector2i.ZERO, cell)).get_used_rect()
	var feet := sprite.global_position
	var head := feet + Vector3.UP * sprite.height * sprite.stretch * drawn.size.y / cell.y
	var pixels := _camera.unproject_position(feet).y - _camera.unproject_position(head).y
	return pixels / get_viewport().get_visible_rect().size.y
