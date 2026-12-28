extends GutTest
## Saving must survive damaged files and an app killed at any moment (ADR-0005).

const PATH := "user://test_save/save.json"

var _catalog: ContentCatalog
var _store: SaveStore


func before_each() -> void:
	_catalog = ContentLoader.new().load_all()
	DirAccess.make_dir_recursive_absolute(PATH.get_base_dir())
	for file in DirAccess.get_files_at(PATH.get_base_dir()):
		DirAccess.remove_absolute(PATH.get_base_dir().path_join(file))
	_store = SaveStore.new(_catalog, PATH)


func _state(hp: int) -> GameState:
	var state := GameState.new()
	state.player_position = Vector2(3.25, -1.5)
	for id: String in ["creature.ember_lynx", "creature.wave_heron"]:
		state.party.add(state.new_creature(_catalog.creatures[id]))
	state.party.members[0].hp = hp
	state.quest("quest.first_bond").state = QuestDefinition.READY
	state.quest("quest.first_bond").count = 1
	return state


func _damage(path: String) -> void:
	var text := FileAccess.get_file_as_string(path)
	FileAccess.open(path, FileAccess.WRITE).store_string(text.left(text.length() / 2))


func test_everything_comes_back_with_the_right_types() -> void:
	assert_true(_store.write(_state(17)))
	var loaded := SaveStore.new(_catalog, PATH).read()
	assert_eq(SaveCodec.encode(loaded), SaveCodec.encode(_state(17)))
	assert_typeof(loaded.party.members[0].hp, TYPE_INT)
	assert_eq(loaded.new_creature(_catalog.creatures["creature.ember_lynx"]).uid, "c3")


func test_no_save() -> void:
	assert_null(_store.read())
	assert_eq(_store.status, SaveStore.Status.MISSING)


func test_damaged_save_falls_back_to_the_backup() -> void:
	_store.write(_state(10))
	_store.write(_state(20))
	_damage(PATH)
	assert_eq(_store.read().party.members[0].hp, 10)
	assert_eq(_store.status, SaveStore.Status.RECOVERED)
	_store.write(_state(30))
	_damage(PATH)
	assert_eq(_store.read().party.members[0].hp, 10, "the damaged file did not replace the backup")


func test_both_files_damaged_is_reported() -> void:
	_store.write(_state(10))
	_store.write(_state(20))
	_damage(PATH)
	_damage(PATH + ".backup")
	assert_null(_store.read())
	assert_eq(_store.status, SaveStore.Status.BROKEN)


func test_killed_at_every_step_keeps_a_save() -> void:
	for step in 3:
		before_each()
		_store.write(_state(10))
		_store.write(_state(20))
		_store.stop_after = step
		assert_false(_store.write(_state(30)))
		_store.stop_after = 99
		var loaded := _store.read()
		assert_not_null(loaded, "step %d" % step)
		assert_eq(loaded.party.members[0].hp, 20, "step %d" % step)
		assert_true(_store.write(_state(40)), "saving works again")
		assert_eq(_store.read().party.members[0].hp, 40)


func test_newer_save_is_refused_and_left_alone() -> void:
	var data := SaveCodec.encode(_state(10))
	data["save_version"] = SaveCodec.VERSION + 1
	var text := JSON.stringify(data)
	FileAccess.open(PATH, FileAccess.WRITE).store_string(text)
	assert_null(_store.read())
	assert_eq(_store.status, SaveStore.Status.TOO_NEW)
	assert_false(_store.write(_state(20)))
	assert_eq(FileAccess.get_file_as_string(PATH), text)


func test_wrong_values_are_refused() -> void:
	var changes: Array[Callable] = [
		func(d: Dictionary) -> void: d["party"][0]["species"] = "creature.none",
		func(d: Dictionary) -> void: d["party"][0]["hp"] = -1,
		func(d: Dictionary) -> void: d["party"][0]["hp"] = 1.5,
		func(d: Dictionary) -> void: d["party"][1]["uid"] = d["party"][0]["uid"],
		func(d: Dictionary) -> void: d["party"].append_array([{}, {}, {}, {}, {}]),
		func(d: Dictionary) -> void: d["quests"]["quest.first_bond"]["state"] = "done",
		func(d: Dictionary) -> void: d["player"] = [1, 2],
		func(d: Dictionary) -> void: d.erase("next_uid"),
	]
	for i in changes.size():
		var data: Dictionary = JSON.parse_string(JSON.stringify(SaveCodec.encode(_state(10))))
		assert_not_null(SaveCodec.decode(data, _catalog))
		changes[i].call(data)
		assert_null(SaveCodec.decode(data, _catalog), "change %d" % i)


func test_lower_species_maximum_applies_to_old_saves() -> void:
	var data := SaveCodec.encode(_state(50))
	_catalog.creatures["creature.ember_lynx"].max_hp = 30
	assert_eq(SaveCodec.decode(data, _catalog).party.members[0].hp, 30)


func test_new_game_keeps_the_old_file_under_another_name() -> void:
	_store.write(_state(10))
	assert_true(_store.set_aside())
	assert_false(FileAccess.file_exists(PATH))
	assert_eq(DirAccess.get_files_at(PATH.get_base_dir()).size(), 1)
