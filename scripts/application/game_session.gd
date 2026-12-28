class_name GameSession
extends RefCounted
## Runs the use cases of the game: talk, walk in tall grass, battle, save. Scenes call this
## object and show the result; rules stay in the domain classes.

const START_POSITION := Vector2(0.0, 4.2)

var state: GameState
var catalog: ContentCatalog

var _store: SaveStore
var _rng: RandomNumberGenerator
var _grass_distance := 0.0


func _init(content: ContentCatalog, store: SaveStore, rng: RandomNumberGenerator) -> void:
	catalog = content
	_store = store
	_rng = rng


# --- save --------------------------------------------------------------------

func start_new_game() -> bool:
	if not _store.set_aside():
		return false
	state = GameState.new()
	state.player_position = START_POSITION
	_grass_distance = 0.0
	return save()


func continue_game() -> SaveStore.Status:
	var loaded := _store.read()
	if loaded != null:
		state = loaded
		_grass_distance = 0.0
	return _store.status


## Looks at the save without starting the game.
func peek() -> SaveStore.Status:
	_store.read()
	return _store.status


func save() -> bool:
	return state != null and _store.write(state)


# --- quest and dialogue ------------------------------------------------------

func quest_of(npc_id: String) -> QuestDefinition:
	for quest: QuestDefinition in catalog.quests.values():
		if quest.giver == npc_id:
			return quest
	return null


## Text keys to show. Quest changes and healing happen right away and are saved.
func talk_to(npc_id: String) -> PackedStringArray:
	var quest := quest_of(npc_id)
	if quest == null:
		return []
	var progress := state.quest(quest.id)
	var lines := quest.dialogue[progress.state]
	match progress.state:
		QuestDefinition.NOT_STARTED:
			state.party.add(state.new_creature(catalog.creatures[quest.starter]))
			progress.state = QuestDefinition.ACTIVE
		QuestDefinition.READY:
			progress.state = QuestDefinition.COMPLETED
	state.party.heal_all(catalog)
	save()
	return lines


# --- wild creatures ----------------------------------------------------------

## Call while the player walks in tall grass. Returns a battle when a creature appears.
func walk_in_grass(distance: float, encounter_id: String) -> Battle:
	if state.party.first_healthy() == null:
		return null
	var table := catalog.encounters[encounter_id]
	_grass_distance += distance
	if _grass_distance <= table.safe_distance or not table.appears(distance, _rng):
		return null
	_grass_distance = 0.0
	return start_battle(table.pick(_rng))


func start_battle(species_id: String) -> Battle:
	return Battle.new(catalog, state.party, state.new_creature(catalog.creatures[species_id]), _rng)


## Applies the result of a battle. Returns true when a quest objective has just been met.
func finish_battle(battle: Battle) -> bool:
	var objective_met := false
	if battle.outcome == Battle.Outcome.CAPTURED:
		for id in state.quests:
			objective_met = state.quest(id).record("capture", catalog.quests[id]) or objective_met
	elif battle.outcome == Battle.Outcome.LOST:
		state.party.heal_all(catalog)
		state.player_position = START_POSITION
	save()
	return objective_met


func move_to_front(uid: String) -> void:
	if state.party.move_to_front(uid):
		save()
