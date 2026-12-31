extends GutTest
## Checks that the project itself is set up correctly. No gameplay here.


func test_engine_version_is_pinned() -> void:
	var version := Engine.get_version_info()
	assert_eq("%d.%d.%d" % [version.major, version.minor, version.patch], "4.7.2")


func test_main_scene_loads() -> void:
	var path: String = ProjectSettings.get_setting("application/run/main_scene")
	var scene := load(path) as PackedScene
	assert_not_null(scene, "Main scene must load: %s" % path)
	if scene == null:
		return
	var root := scene.instantiate()
	add_child_autofree(root)
	assert_true(root.is_inside_tree())


func test_orientation_is_landscape() -> void:
	var orientation: int = ProjectSettings.get_setting("display/window/handheld/orientation")
	assert_has([DisplayServer.SCREEN_LANDSCAPE, DisplayServer.SCREEN_SENSOR_LANDSCAPE], orientation)


func test_player_walks_with_keyboard_action() -> void:
	var path: String = ProjectSettings.get_setting("application/run/main_scene")
	var root := (load(path) as PackedScene).instantiate()
	add_child_autofree(root)
	var player := root.get_node("Player") as PrototypePlayer
	var start := player.position
	Input.action_press("ui_right")
	await wait_physics_frames(20)
	Input.action_release("ui_right")
	assert_gt(player.position.x, start.x + 0.5)
	assert_almost_eq(
		player.position.y, PrototypeValley.height(player.position.x, player.position.z), 0.01
	)


func test_every_graphics_option_can_be_selected() -> void:
	var path: String = ProjectSettings.get_setting("application/run/main_scene")
	var root := (load(path) as PackedScene).instantiate()
	add_child_autofree(root)
	var sprite := root.get_node("Player/Sprite") as PrototypeSprite
	var lighting := root.get_node("Lighting") as PrototypeLighting
	var camera := root.get_node("Camera3D") as Camera3D

	var shaders: Array[String] = []
	for method: PrototypeSprite.Method in PrototypeSprite.Method.values():
		root.set_sprite_method(method)
		shaders.append((sprite.material_override as ShaderMaterial).shader.resource_path)
	assert_eq(shaders, PrototypeSprite.SHADERS.values())

	for level: PrototypeDof.Level in PrototypeDof.Level.values():
		root.set_dof(level)
		var attributes := camera.attributes as CameraAttributesPractical
		assert_eq(attributes.dof_blur_far_enabled, level != PrototypeDof.Level.OFF)
	assert_almost_eq((camera.attributes as CameraAttributesPractical).dof_blur_amount, 0.1, 0.001)

	for mode: PrototypeLighting.Mode in PrototypeLighting.Mode.values():
		root.set_lighting(mode)
		var lamps := lighting.find_children("*", "OmniLight3D", true, false)
		assert_eq(lamps.size(), 4)
		for lamp: OmniLight3D in lamps:
			assert_eq(lamp.visible, mode == PrototypeLighting.Mode.NIGHT)


func test_measured_hero_is_the_approved_sprite_at_the_official_size() -> void:
	var path: String = ProjectSettings.get_setting("application/run/main_scene")
	var root := (load(path) as PackedScene).instantiate()
	add_child_autofree(root)
	var player := root.get_node("Player") as PrototypePlayer
	var sprite := root.get_node("Player/Sprite") as PrototypeSprite
	assert_eq(sprite.texture.resource_path, "res://assets/characters/aris/aris_walk_sheet.png")
	assert_eq(sprite.cell_size(), Vector2i(384, 704))
	assert_between(root._hero_screen_share(), 0.26, 0.28)
	var material := sprite.material_override as ShaderMaterial
	player.walk_on_the_spot(0.0)
	var first: Vector4 = material.get_shader_parameter("region")
	player.walk_on_the_spot(1.5 / PrototypePlayer.WALK_FPS)
	assert_ne(material.get_shader_parameter("region"), first, "Aris must walk while measuring")


func test_benchmark_numbers() -> void:
	var frames := PackedFloat64Array()
	frames.resize(200)
	frames.fill(10.0)
	frames[7] = 40.0
	frames[90] = 60.0
	var summary := PrototypeBenchmark.summarize(frames)
	assert_eq(summary["frames"], 200)
	assert_almost_eq(summary["avg_fps"], 200000.0 / 2080.0, 0.001)
	assert_almost_eq(summary["low_1_percent_fps"], 20.0, 0.001)
	assert_almost_eq(summary["p95_ms"], 10.0, 0.001)
