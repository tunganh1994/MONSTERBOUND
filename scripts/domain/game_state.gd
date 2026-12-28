class_name GameState
extends RefCounted
## Everything that belongs to one save.

var party := Party.new()
## Quest id -> progress.
var quests: Dictionary[String, QuestProgress] = {}
## Place in the area on the ground plane (x, z), in metres.
var player_position := Vector2.ZERO
## Source of new creature uids. Only grows, so a uid is never used twice.
var next_uid := 1


func quest(id: String) -> QuestProgress:
	if not quests.has(id):
		quests[id] = QuestProgress.new()
	return quests[id]


func new_creature(species: CreatureDefinition) -> CreatureInstance:
	var creature := CreatureInstance.new("c%d" % next_uid, species)
	next_uid += 1
	return creature
