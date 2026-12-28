class_name ContentCatalog
extends RefCounted
## All static content, looked up by stable id.

var creatures: Dictionary[String, CreatureDefinition] = {}
var moves: Dictionary[String, MoveDefinition] = {}
var quests: Dictionary[String, QuestDefinition] = {}
var encounters: Dictionary[String, EncounterTable] = {}
var types: Array[String] = []
## Attacking type -> defending type -> factor. Missing pairs count as 1.
var type_factors: Dictionary[String, Dictionary] = {}


func effectiveness(attack_type: String, defender: CreatureDefinition) -> float:
	var factor := 1.0
	for type in defender.types:
		factor *= float(type_factors.get(attack_type, {}).get(type, 1.0))
	return factor
