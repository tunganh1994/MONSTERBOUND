extends SceneTree
## Films Aris on a fixed route in the demo, to compare two walk sheets side by side.
## Not a test. Needs a window (or xvfb-run) and --fixed-fps 60:
##   SHEET=res://.../sheet.png OUT=/tmp/walk/new_ FROM=0 TO=206 godot --path . --fixed-fps 60 -s tests/demo/record_walk.gd
## The JSON of the sheet lies beside it under the same name. FROM and TO allow several runs at once.
## FOV=20 is the camera of the game; the smaller default shows the figure closer.

const ROUTE := [
	["", 20], ["move_right", 28], ["move_down", 16], ["move_left", 28], ["move_up", 16],
	["move_right", 28], ["move_down", 16], ["move_left", 28], ["move_up", 16], ["", 10],
]


func _initialize() -> void:
	_run.call_deferred()


func _setting(name: String, fallback: String) -> String:
	return OS.get_environment(name) if OS.has_environment(name) else fallback


func _run() -> void:
	var first := int(_setting("FROM", "0"))
	var last := int(_setting("TO", "206"))
	var out := _setting("OUT", "/tmp/walk_")
	# Undrawn frames are cheap. This switch is only safe together with --fixed-fps.
	RenderingServer.render_loop_enabled = false
	var demo: DemoMain = (load("res://scenes/demo/demo_main.tscn") as PackedScene).instantiate()
	demo.save_path = "user://record_walk_%d_%d.json" % [OS.get_process_id(), first]
	root.add_child(demo)
	await process_frame
	demo.session.start_new_game()
	demo._enter_world("")
	demo._hud.hide()
	var player := demo.world.player
	var sheet := _setting("SHEET", "")
	if sheet != "":
		player._sprite.texture = load(sheet)
		player.animation.sheet_info = sheet.get_basename() + ".json"
		player.animation._ready()
	player.position = Vector3(3.4, 0.0, 1.9)
	demo.world.set_physics_process(false)
	var camera: Camera3D = demo.world.get_node("Camera3D")
	camera.fov = float(_setting("FOV", "11.5"))
	camera.position.x = 5.1
	var picture := 0
	for leg: Array in ROUTE:
		if leg[0] != "":
			Input.action_press(leg[0])
		for i: int in leg[1]:
			if picture >= last:
				quit()
				return
			# Two game frames for each picture: 30 pictures per second.
			RenderingServer.render_loop_enabled = false
			await process_frame
			RenderingServer.render_loop_enabled = picture >= first
			await process_frame
			if picture >= first:
				await RenderingServer.frame_post_draw
				root.get_texture().get_image().save_jpg("%s%04d.jpg" % [out, picture], 0.96)
			picture += 1
		if leg[0] != "":
			Input.action_release(leg[0])
	quit()
