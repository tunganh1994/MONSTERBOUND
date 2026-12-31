extends GutTest
## The whole loop without any scene: talk, meet, capture, report, save, restart.

const PROFESSOR := "npc.professor"
const QUEST := "quest.first_bond"
const PATH := "user://test_session/save.json"

var _catalog: ContentCatalog
var _rng: RandomNumberGenerator
var _session: GameSession


func before_each() -> void:
	_catalog = ContentLoader.new().load_all()
	DirAccess.make_dir_recursive_absolute(PATH.get_base_dir())
	for file in DirAccess.get_files_at(PATH.get_base_dir()):
		DirAccess.remove_absolute(PATH.get_base_dir().path_join(file))
	_rng = RandomNumberGenerator.new()
	_rng.seed = 3
	_session = _new_session()
	_session.start_new_game()


func _new_session() -> GameSession:
	return GameSession.new(_catalog, SaveStore.new(_catalog, PATH), _rng)


func _capture_one() -> bool:
	while true:
		var battle := _session.start_battle("creature.azure_pangolin")
		battle.wild.hp = 1
		battle.submit(BattleAction.new(BattleAction.Kind.CAPTURE))
		if battle.outcome == Battle.Outcome.CAPTURED:
			return _session.finish_battle(battle)
		_session.state.party.heal_all(_catalog)
	return false


func test_no_encounter_before_the_first_creature() -> void:
	for i in 500:
		assert_null(_session.walk_in_grass(1.0, "encounter.lakeside_path"))


func test_quest_from_start_to_end_survives_a_restart() -> void:
	assert_eq(_session.talk_to(PROFESSOR)[0], "PROF_HELLO_1")
	assert_eq(_session.state.party.members.size(), 1)
	assert_eq(_session.talk_to(PROFESSOR)[0], "PROF_ACTIVE_1")
	assert_eq(_session.state.party.members.size(), 1, "only one starter")
	assert_true(_capture_one())

	var restarted := _new_session()
	assert_eq(restarted.continue_game(), SaveStore.Status.OK)
	assert_eq(restarted.state.party.members.size(), 2)
	assert_eq(restarted.state.quest(QUEST).state, QuestDefinition.READY)
	assert_eq(restarted.talk_to(PROFESSOR)[0], "PROF_READY_1")
	assert_eq(restarted.state.quest(QUEST).state, QuestDefinition.COMPLETED)
	assert_eq(restarted.talk_to(PROFESSOR)[0], "PROF_DONE_1")


func test_grass_is_safe_right_after_a_battle() -> void:
	_session.talk_to(PROFESSOR)
	var walked := 0.0
	while _session.walk_in_grass(0.1, "encounter.lakeside_path") == null:
		walked += 0.1
	assert_gt(walked, 2.8)
	for i in 29:
		assert_null(_session.walk_in_grass(0.1, "encounter.lakeside_path"))


func test_losing_heals_and_returns_to_the_start() -> void:
	_session.talk_to(PROFESSOR)
	_session.state.player_position = Vector2(20, 2)
	var battle := _session.start_battle("creature.wave_heron")
	battle.active.hp = 1
	while battle.phase != Battle.Phase.ENDED:
		battle.active.hp = 1
		battle.wild.hp = 50
		battle.submit(BattleAction.new(BattleAction.Kind.MOVE, "move.tackle"))
	_session.finish_battle(battle)
	assert_eq(_session.state.player_position, GameSession.START_POSITION)
	assert_false(_session.state.party.members[0].is_fainted())
