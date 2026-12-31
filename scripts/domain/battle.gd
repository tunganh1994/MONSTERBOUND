class_name Battle
extends RefCounted
## One battle against one wild creature. Knows nothing about scenes, input or files.
## submit() resolves a whole turn and returns what happened, in order, for the screen to play.

enum Team { PLAYER, WILD }
enum Phase { CHOOSE, REPLACE, ENDED }
enum Outcome { NONE, WON, LOST, CAPTURED, FLED }

var phase := Phase.CHOOSE
var outcome := Outcome.NONE
var active: CreatureInstance
var wild: CreatureInstance

var _catalog: ContentCatalog
var _party: Party
var _rng: RandomNumberGenerator
var _events: Array[Dictionary] = []


func _init(
	catalog: ContentCatalog, party: Party, wild_creature: CreatureInstance, rng: RandomNumberGenerator
) -> void:
	_catalog = catalog
	_party = party
	_rng = rng
	wild = wild_creature
	active = party.first_healthy()
	assert(active != null, "A battle needs a healthy creature")


func creature(team: Team) -> CreatureInstance:
	return active if team == Team.PLAYER else wild


func species(team: Team) -> CreatureDefinition:
	return _catalog.creatures[creature(team).species_id]


func capture_chance() -> int:
	return BattleRules.capture_chance(wild, species(Team.WILD))


func can_capture() -> bool:
	return phase == Phase.CHOOSE and not _party.is_full()


## The only list of allowed actions. Menus, the AI and submit() all use it.
func legal_actions(team: Team) -> Array[BattleAction]:
	var actions: Array[BattleAction] = []
	if phase == Phase.ENDED or (phase == Phase.REPLACE and team == Team.WILD):
		return actions
	if phase == Phase.CHOOSE:
		for move_id in species(team).move_ids:
			actions.append(BattleAction.new(BattleAction.Kind.MOVE, move_id))
	if team == Team.WILD:
		return actions
	for member in _party.members:
		if member != active and not member.is_fainted():
			actions.append(BattleAction.new(BattleAction.Kind.SWITCH, member.uid))
	if phase == Phase.CHOOSE:
		if can_capture():
			actions.append(BattleAction.new(BattleAction.Kind.CAPTURE))
		actions.append(BattleAction.new(BattleAction.Kind.FLEE))
	return actions


func is_legal(team: Team, action: BattleAction) -> bool:
	return legal_actions(team).any(func(allowed: BattleAction) -> bool: return allowed.equals(action))


## What the basic AI would do for a team.
func ai_choice(team: Team) -> BattleAction:
	var other := Team.WILD if team == Team.PLAYER else Team.PLAYER
	return BattleAi.choose(legal_actions(team), species(team), species(other), _catalog, _rng)


## Resolves the player's action and the wild creature's answer. An illegal action changes
## nothing and returns no events.
func submit(action: BattleAction) -> Array[Dictionary]:
	_events = []
	if not is_legal(Team.PLAYER, action):
		return _events
	if phase == Phase.REPLACE:
		_switch_to(action.target)
		phase = Phase.CHOOSE
		return _events

	var answer := ai_choice(Team.WILD)
	match action.kind:
		BattleAction.Kind.FLEE:
			_events.append({"kind": "fled"})
			_end(Outcome.FLED)
		BattleAction.Kind.CAPTURE:
			_capture()
		BattleAction.Kind.SWITCH:
			_switch_to(action.target)
		BattleAction.Kind.MOVE:
			if _acts_first():
				_use_move(Team.PLAYER, action.target)
				if not wild.is_fainted():
					_use_move(Team.WILD, answer.target)
			else:
				_use_move(Team.WILD, answer.target)
				if not active.is_fainted():
					_use_move(Team.PLAYER, action.target)
			_check_faints()
			return _events
	if phase != Phase.ENDED:
		_use_move(Team.WILD, answer.target)
		_check_faints()
	return _events


func _acts_first() -> bool:
	var own := species(Team.PLAYER).speed
	var other := species(Team.WILD).speed
	return own > other or (own == other and _rng.randf() < 0.5)


func _use_move(team: Team, move_id: String) -> void:
	var target_team := Team.WILD if team == Team.PLAYER else Team.PLAYER
	var move := _catalog.moves[move_id]
	var target := creature(target_team)
	if _rng.randi_range(1, 100) > move.accuracy:
		_events.append({"kind": "missed", "team": team, "move": move_id})
		return
	var critical := _rng.randf() < BattleRules.CRITICAL_CHANCE
	var roll := _rng.randf_range(BattleRules.MIN_ROLL, 1.0)
	var amount := BattleRules.damage(move, species(team), species(target_team), _catalog, critical, roll)
	target.hp = maxi(0, target.hp - amount)
	_events.append({
		"kind": "hit", "team": team, "move": move_id, "damage": amount, "hp": target.hp,
		"critical": critical, "effectiveness": _catalog.effectiveness(move.type, species(target_team)),
	})


func _switch_to(uid: String) -> void:
	active = _party.find(uid)
	_events.append({"kind": "switched", "uid": uid})


func _capture() -> void:
	var caught := _rng.randi_range(1, 100) <= capture_chance()
	_events.append({"kind": "capture", "caught": caught})
	if caught:
		_party.add(wild)
		_end(Outcome.CAPTURED)


func _check_faints() -> void:
	if wild.is_fainted():
		_events.append({"kind": "fainted", "team": Team.WILD})
		_end(Outcome.WON)
	elif active.is_fainted():
		_events.append({"kind": "fainted", "team": Team.PLAYER})
		if _party.first_healthy() == null:
			_end(Outcome.LOST)
		else:
			phase = Phase.REPLACE


func _end(result: Outcome) -> void:
	outcome = result
	phase = Phase.ENDED
