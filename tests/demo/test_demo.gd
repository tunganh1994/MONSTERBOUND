extends GutTest
## Plays the demo through its real scenes: keys to walk and buttons to choose.

const SCENE := "res://scenes/demo/demo_main.tscn"
const FOLDER := "user://test_demo"
const QUEST := "quest.first_bond"

var _demo: DemoMain


func before_each() -> void:
	TranslationServer.set_locale("vi")
	DirAccess.make_dir_recursive_absolute(FOLDER)
	for file in DirAccess.get_files_at(FOLDER):
		DirAccess.remove_absolute(FOLDER.path_join(file))
	Engine.time_scale = 8.0
	_open()


func after_each() -> void:
	Engine.time_scale = 1.0
	get_tree().auto_accept_quit = true
	_release()


func _open() -> void:
	_demo = (load(SCENE) as PackedScene).instantiate()
	_demo.save_path = FOLDER + "/save.json"
	_demo.rng.seed = 11
	add_child_autofree(_demo)


func _release() -> void:
	for action: String in ["move_left", "move_right", "move_up", "move_down"]:
		Input.action_release(action)


## Holds the walking keys until the place is reached or a battle starts.
func _walk_to(x: float, z: float) -> void:
	for i in 400:
		_release()
		if _demo.battle_view != null:
			return
		var offset := Vector2(x - _demo.world.player.position.x, z - _demo.world.player.position.z)
		if offset.length() < 0.45:
			return
		if absf(offset.x) > 0.25:
			Input.action_press("move_right" if offset.x > 0.0 else "move_left")
		if absf(offset.y) > 0.25:
			Input.action_press("move_down" if offset.y > 0.0 else "move_up")
		await wait_physics_frames(1)
	fail_test("did not reach %s, %s; stopped at %s" % [x, z, _demo.world.player.position])


func _press(text_key: String) -> bool:
	for button: Button in _demo.find_children("*", "Button", true, false):
		if button.is_visible_in_tree() and not button.disabled and button.text.begins_with(tr(text_key).get_slice("{", 0).strip_edges()):
			button.pressed.emit()
			return true
	return false


func _talk() -> void:
	var event := InputEventAction.new()
	event.action = "interact"
	event.pressed = true
	Input.parse_input_event(event)
	await wait_process_frames(2)
	for i in 10:
		if not _press("UI_NEXT"):
			return
		await wait_process_frames(1)


## Weakens the wild creature, then uses the crystal until the battle is over.
func _bond() -> void:
	while _demo.battle_view != null:
		var battle: Battle = _demo.battle_view._battle
		if battle.phase == Battle.Phase.CHOOSE and battle.wild.hp > 20 and battle.active.hp > 25:
			if _press("BATTLE_ATTACK"):
				_press("MOVE_TACKLE")
		else:
			_press("BATTLE_CAPTURE")
		await wait_process_frames(1)


func test_whole_loop_from_new_game_to_finished_quest() -> void:
	assert_true(_press("UI_NEW_GAME"))
	await wait_physics_frames(2)
	await _walk_to(1.9, 3.1)
	assert_eq(_demo.world.neighbour, "npc.professor")
	await _talk()
	assert_eq(_demo.session.state.party.members.size(), 1)
	assert_ne(_demo.world.process_mode, Node.PROCESS_MODE_DISABLED, "the world runs again after the talk")

	var battles := 0
	while _demo.session.state.quest(QUEST).state == QuestDefinition.ACTIVE and battles < 12:
		await _walk_to(9.0, 5.2)
		while _demo.battle_view == null:
			await _walk_to(12.4, 1.6)
			await _walk_to(16.0, 1.6)
		battles += 1
		await _bond()
		await wait_physics_frames(3)
	gut.p("battles until the first bond: %d" % battles)
	assert_eq(_demo.session.state.quest(QUEST).state, QuestDefinition.READY)
	assert_eq(_demo.session.state.party.members.size(), 2)

	var place := _demo.world.player.position
	_demo.queue_free()
	await wait_process_frames(2)
	_open()
	assert_true(_press("UI_CONTINUE"), "a fresh start offers to continue")
	await wait_physics_frames(2)
	assert_eq(_demo.session.state.party.members.size(), 2)
	assert_almost_eq(_demo.world.player.position, place, Vector3.ONE * 0.1)

	await _walk_to(9.0, 5.2)
	while _demo.battle_view != null:
		_press("BATTLE_FLEE")
		await wait_process_frames(1)
	await _walk_to(9.0, 5.2)
	await _walk_to(1.9, 3.1)
	await _talk()
	assert_eq(_demo.session.state.quest(QUEST).state, QuestDefinition.COMPLETED)


func test_menus_fit_every_screen_shape() -> void:
	_press("UI_NEW_GAME")
	await wait_physics_frames(2)
	_demo.session.talk_to("npc.professor")
	for i in 5:
		_demo.session.state.party.add(
			_demo.session.state.new_creature(_demo.session.catalog.creatures["creature.wave_heron"])
		)
	var window := get_window()
	var before := window.size
	for size: Vector2i in [Vector2i(1024, 768), Vector2i(1280, 800), Vector2i(1280, 720), Vector2i(1560, 720)]:
		window.size = size
		await wait_process_frames(3)
		_check_inside("world %s" % size)
		_press("UI_PARTY")
		await wait_process_frames(2)
		_check_inside("team %s" % size)
		_press("UI_CLOSE")
		_demo.world.battle_started.emit(_demo.session.start_battle("creature.azure_pangolin"))
		while not _press("BATTLE_ATTACK"):
			await wait_process_frames(1)
		await wait_process_frames(2)
		_check_inside("battle %s" % size)
		_press("BATTLE_BACK")
		await wait_process_frames(1)
		_press("BATTLE_FLEE")
		while _demo.battle_view != null:
			await wait_process_frames(1)
		await wait_process_frames(2)
	window.size = before


func _check_inside(where: String) -> void:
	var screen := get_viewport().get_visible_rect()
	for button: Button in _demo.find_children("*", "Button", true, false):
		if button.is_visible_in_tree():
			assert_true(screen.encloses(button.get_global_rect()), "%s: %s" % [where, button.text])
			assert_true(button.size.y >= UiStyle.TOUCH_HEIGHT, "%s: %s is large enough" % [where, button.text])


func test_leaving_a_battle_resumes_the_world_in_the_same_place() -> void:
	_press("UI_NEW_GAME")
	await wait_physics_frames(2)
	_demo.session.talk_to("npc.professor")
	await _walk_to(-1.0, 4.0)
	var place := _demo.world.player.position
	_demo.world.battle_started.emit(_demo.session.start_battle("creature.wave_heron"))
	while not _press("BATTLE_FLEE"):
		await wait_process_frames(1)
	while _demo.battle_view != null:
		await wait_process_frames(1)
	await wait_physics_frames(2)
	assert_almost_eq(_demo.world.player.position, place, Vector3.ONE * 0.05)
	await _walk_to(-2.0, 4.0)


func test_a_new_game_asks_before_it_replaces_a_save() -> void:
	_press("UI_NEW_GAME")
	await wait_physics_frames(2)
	_demo.queue_free()
	await wait_process_frames(2)
	_open()
	_press("UI_NEW_GAME")
	await wait_process_frames(1)
	assert_null(_demo.world, "nothing starts before the player confirms")
	assert_true(_press("UI_YES"))
	await wait_physics_frames(2)
	assert_not_null(_demo.world)
	assert_gt(DirAccess.get_files_at(FOLDER).size(), 1, "the old save is kept")


func test_aris_steps_aside_so_that_the_speaker_stays_visible() -> void:
	_press("UI_NEW_GAME")
	await wait_physics_frames(2)
	await _walk_to(1.9, 3.1)
	await _talk()
	await wait_seconds(0.6)
	assert_gt(absf(_demo.world.player.position.x - WorldView.PROFESSOR_PLACE.x), WorldView.SIDE_STEP - 0.05)
	assert_eq(_demo.world.neighbour, "npc.professor", "still close enough to talk")


func test_the_professor_talks_while_the_world_stands_still() -> void:
	_press("UI_NEW_GAME")
	await wait_physics_frames(2)
	await _walk_to(1.0, 2.6)
	var professor: StandingFigure = _demo.world.find_children("*", "StandingFigure", true, false)[0]
	_demo.world.neighbour_changed.emit(_demo.world.neighbour)
	_demo._talk()
	assert_false(_demo.world.can_process())
	assert_true(professor.can_process())
	assert_true(professor.is_talking())
	for i in 20:
		_press("UI_NEXT")
	assert_false(professor.is_talking(), "quiet when the box is closed")


func test_nothing_moves_between_the_encounter_and_the_battle() -> void:
	_press("UI_NEW_GAME")
	await wait_physics_frames(2)
	_demo.session.talk_to("npc.professor")
	_demo.world.battle_started.emit(_demo.session.start_battle("creature.wave_heron"))
	var place := _demo.world.player.position
	Input.action_press("move_right")
	while _demo.battle_view == null:
		assert_eq(_demo.world.player.position, place)
		await wait_physics_frames(1)
	_release()
	while _demo.battle_view != null:
		_press("BATTLE_FLEE")
		await wait_process_frames(1)
	await wait_physics_frames(2)
	await _walk_to(place.x + 2.0, place.z)


func test_pressed_grass_springs_back_and_comes_to_rest() -> void:
	assert_gt(TallGrass.spring(0.0), 0.4)
	assert_lt(TallGrass.spring(0.3), 0.0, "it swings past the middle")
	assert_almost_eq(TallGrass.spring(2.0), 0.0, 0.01)
