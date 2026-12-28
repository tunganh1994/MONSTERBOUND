extends GutTest
## Checks for the ARIS-2D-001 experiment. Delete together with prototypes/aris_2d_001/.

const SCENE := "res://prototypes/aris_2d_001/aris_2d_001.tscn"
const Facing := Aris2dAnimationController.Facing

var _root: Node3D
var _aris: Aris2dCharacter


func before_each() -> void:
	_root = (load(SCENE) as PackedScene).instantiate()
	add_child_autofree(_root)
	_aris = _root.get_node("Aris")
	await wait_physics_frames(2)


func after_each() -> void:
	for action: String in ["ui_left", "ui_right", "ui_up", "ui_down"]:
		Input.action_release(action)


func _hold(actions: Array[String], frames: int) -> Vector3:
	var start := _aris.position
	for action in actions:
		Input.action_press(action)
	await wait_physics_frames(frames)
	var moved := _aris.position - start
	for action in actions:
		Input.action_release(action)
	return moved


func test_four_directions_walk_and_keep_facing_when_idle() -> void:
	var cases: Dictionary[String, Facing] = {
		"ui_right": Facing.RIGHT, "ui_left": Facing.LEFT, "ui_up": Facing.UP, "ui_down": Facing.DOWN,
	}
	for action: String in cases:
		await _hold([action], 20)
		assert_eq(_aris.animation.facing, cases[action], action)
		assert_true(_aris.animation.walking, action)
		await wait_physics_frames(3)
		assert_false(_aris.animation.walking, "%s released" % action)
		assert_eq(_aris.animation.facing, cases[action], "%s idle" % action)


func test_diagonal_is_not_faster_and_stays_on_the_ground() -> void:
	var straight := (await _hold(["ui_right"], 30)).length()
	var diagonal := await _hold(["ui_left", "ui_down"], 30)
	assert_almost_eq(diagonal.length(), straight, 0.08)
	assert_almost_eq(absf(diagonal.x), absf(diagonal.z), 0.02)
	assert_eq(_aris.position.y, 0.0)


func test_facing_does_not_flicker_on_a_diagonal() -> void:
	var facing := Facing.DOWN
	for i in 20:
		var wobble := 0.05 if i % 2 == 0 else -0.05
		facing = Aris2dAnimationController.pick_facing(Vector2(0.7 + wobble, 0.7 - wobble), facing)
		assert_eq(facing, Facing.DOWN)
	assert_eq(Aris2dAnimationController.pick_facing(Vector2(1.0, 0.2), facing), Facing.RIGHT)


func test_solid_props_block_and_flowers_do_not() -> void:
	for prop: String in ["Tree2", "Rock", "Lamp"]:
		var node := _root.get_node("Clearing/" + prop) as Node3D
		_aris.position = Vector3(node.position.x, 0.0, node.position.z + 2.8)
		await _hold(["ui_up"], 110)
		assert_gt(_aris.position.z, node.position.z + 0.3, prop)
		assert_false(_aris.animation.walking and prop == "Tree2", "pushing against a tree stands still")
	var flowers := _root.get_node("Clearing/Flowers") as Node3D
	_aris.position = flowers.position + Vector3(-1.0, 0.0, 0.0)
	var moved := await _hold(["ui_right"], 60)
	assert_almost_eq(moved.x, Aris2dCharacter.SPEED, 0.1, "flowers can be walked through")


func test_he_cannot_leave_the_clearing() -> void:
	var area := ClearingBuilder.WALK_AREA.grow(0.05)
	for direction: Vector2 in [Vector2.LEFT, Vector2.RIGHT, Vector2.UP, Vector2.DOWN, Vector2(1, 1), Vector2(-1, -1)]:
		_aris.position = Vector3(0.0, 0.0, 2.0)
		_aris.set_physics_process(false)
		for i in 420:
			_aris.walk(direction, 1.0 / 60.0)
		assert_true(area.has_point(Vector2(_aris.position.x, _aris.position.z)), str(direction))
		_aris.set_physics_process(true)


func test_walk_frames_follow_the_distance() -> void:
	var controller := _aris.animation
	_aris.set_physics_process(false)
	for facing: Vector2 in [Vector2.RIGHT, Vector2.DOWN]:
		controller.advance(Vector2.ZERO, 0.0, 0.1)
		controller.advance(facing, 0.001, 0.0005)
		var changes := 0
		var last := controller.frame_index
		var step := controller.cycle_length() / 600.0
		for i in 600:
			controller.advance(facing, step, step / Aris2dCharacter.SPEED)
			changes += int(controller.frame_index != last)
			last = controller.frame_index
		assert_eq(changes, 6, "one loop shows each of the 6 frames once")
		var fps := 6.0 * Aris2dCharacter.SPEED / controller.cycle_length()
		assert_between(fps, 10.0, 12.5, "playback speed asked for in the specification")


func test_aris_is_as_large_as_in_the_reference_picture() -> void:
	var camera := _root.get_node("Camera3D") as Camera3D
	var stretch := 1.0 / cos(deg_to_rad(Aris2dCamera.PITCH_DEGREES))
	var top := camera.unproject_position(_aris.position + Vector3.UP * Aris2dCamera.FIGURE_HEIGHT * stretch)
	var bottom := camera.unproject_position(_aris.position)
	var share := (bottom.y - top.y) / camera.get_viewport().get_visible_rect().size.y
	assert_almost_eq(share, 0.26, 0.015)
