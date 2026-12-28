extends GutTest
## Battle rules. No scene is opened here.

const MOVE := BattleAction.Kind.MOVE

var _catalog: ContentCatalog
var _rng: RandomNumberGenerator


func before_each() -> void:
	_catalog = ContentLoader.new().load_all()
	_rng = RandomNumberGenerator.new()
	_rng.seed = 7


func _party(species: Array[String]) -> Party:
	var party := Party.new()
	for i in species.size():
		party.add(CreatureInstance.new("p%d" % i, _catalog.creatures[species[i]]))
	return party


func _battle(species: Array[String], wild := "creature.azure_pangolin") -> Battle:
	return Battle.new(
		_catalog, _party(species), CreatureInstance.new("w", _catalog.creatures[wild]), _rng
	)


func _kinds(events: Array[Dictionary]) -> Array:
	return events.map(func(event: Dictionary) -> String: return event["kind"])


func test_same_seed_gives_the_same_battle() -> void:
	var results: Array = []
	for run in 2:
		_rng.seed = 42
		var battle := _battle(["creature.ember_lynx"])
		var log: Array = []
		while battle.phase == Battle.Phase.CHOOSE:
			log.append_array(battle.submit(BattleAction.new(MOVE, "move.tackle")))
		results.append(str(log))
	assert_eq(results[0], results[1])


func test_type_chart_changes_damage() -> void:
	var lynx := _catalog.creatures["creature.ember_lynx"]
	var heron := _catalog.creatures["creature.wave_heron"]
	var wave := _catalog.moves["move.wave_beak"]
	var strong := BattleRules.damage(wave, heron, lynx, _catalog, false, 1.0)
	var weak := BattleRules.damage(wave, heron, heron, _catalog, false, 1.0)
	assert_gt(strong, weak * 3)
	assert_gt(BattleRules.damage(wave, heron, lynx, _catalog, true, 1.0), strong)


func test_faster_creature_acts_first() -> void:
	for seed_value in 20:
		_rng.seed = seed_value
		var events := _battle(["creature.ember_lynx"]).submit(BattleAction.new(MOVE, "move.tackle"))
		assert_eq(events[0]["team"], Battle.Team.PLAYER)


func test_illegal_actions_change_nothing() -> void:
	var battle := _battle(["creature.ember_lynx"])
	for action: BattleAction in [
		BattleAction.new(MOVE, "move.wave_beak"), BattleAction.new(MOVE, "nonsense"),
		BattleAction.new(BattleAction.Kind.SWITCH, "p0"), BattleAction.new(BattleAction.Kind.SWITCH, "w"),
	]:
		assert_eq(battle.submit(action).size(), 0)
	assert_eq(battle.wild.hp, _catalog.creatures["creature.azure_pangolin"].max_hp)
	assert_eq(battle.phase, Battle.Phase.CHOOSE)


func test_wild_creature_only_uses_its_legal_moves() -> void:
	var battle := _battle(["creature.ember_lynx"], "creature.wave_heron")
	for i in 100:
		assert_true(battle.is_legal(Battle.Team.WILD, battle.ai_choice(Battle.Team.WILD)))
	assert_false(battle.legal_actions(Battle.Team.WILD).any(
		func(action: BattleAction) -> bool: return action.kind != MOVE
	))


func test_fainted_creature_must_be_replaced() -> void:
	var battle := _battle(["creature.azure_pangolin", "creature.ember_lynx"], "creature.wave_heron")
	battle.active.hp = 1
	while battle.phase == Battle.Phase.CHOOSE:
		battle.submit(BattleAction.new(MOVE, "move.tackle"))
	assert_eq(battle.phase, Battle.Phase.REPLACE)
	assert_eq(battle.submit(BattleAction.new(MOVE, "move.tackle")).size(), 0, "must switch first")
	assert_eq(_kinds(battle.submit(BattleAction.new(BattleAction.Kind.SWITCH, "p1"))), ["switched"])
	assert_eq(battle.active.uid, "p1")
	assert_eq(battle.phase, Battle.Phase.CHOOSE)


func test_battle_is_lost_when_nobody_can_fight() -> void:
	var battle := _battle(["creature.azure_pangolin"], "creature.wave_heron")
	battle.active.hp = 1
	while battle.phase != Battle.Phase.ENDED:
		battle.submit(BattleAction.new(MOVE, "move.tackle"))
	assert_eq(battle.outcome, Battle.Outcome.LOST)
	assert_eq(battle.legal_actions(Battle.Team.PLAYER).size(), 0)


func test_capture_can_succeed_and_fail() -> void:
	var caught := 0
	for i in 400:
		var battle := _battle(["creature.ember_lynx"])
		battle.wild.hp = 1
		var events := battle.submit(BattleAction.new(BattleAction.Kind.CAPTURE))
		if events[0]["caught"]:
			caught += 1
			assert_eq(battle.outcome, Battle.Outcome.CAPTURED)
			assert_eq(events.size(), 1, "a caught creature does not strike back")
		else:
			assert_gt(events.size(), 1, "after a failed attempt the wild creature acts")
	assert_between(caught / 4.0, 57.0, 72.0, "close to the chance shown to the player")


func test_capture_gets_easier_as_hp_drops() -> void:
	var species := _catalog.creatures["creature.wave_heron"]
	var creature := CreatureInstance.new("w", species)
	var last := BattleRules.capture_chance(creature, species)
	assert_eq(last, 15)
	while creature.hp > 0:
		creature.hp -= 1
		var chance := BattleRules.capture_chance(creature, species)
		assert_true(chance >= last)
		last = chance
	assert_eq(last, species.capture_rate)


func test_full_party_cannot_capture() -> void:
	var six: Array[String] = []
	six.resize(6)
	six.fill("creature.ember_lynx")
	var battle := _battle(six)
	assert_false(battle.can_capture())
	assert_eq(battle.submit(BattleAction.new(BattleAction.Kind.CAPTURE)).size(), 0)


func test_starter_wins_most_battles_but_not_all() -> void:
	for wild: String in ["creature.azure_pangolin", "creature.wave_heron"]:
		var won := 0
		for i in 300:
			var battle := _battle(["creature.ember_lynx"], wild)
			while battle.phase == Battle.Phase.CHOOSE:
				battle.submit(battle.ai_choice(Battle.Team.PLAYER))
			won += int(battle.outcome == Battle.Outcome.WON)
		gut.p("%s: lynx wins %.0f%%" % [wild, won / 3.0])
		assert_between(won / 3.0, 40.0, 95.0, wild)
