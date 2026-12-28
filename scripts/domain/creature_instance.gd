class_name CreatureInstance
extends RefCounted
## One individual. Refers to its species by id and never copies species stats.

var uid: String
var species_id: String
var hp: int


func _init(new_uid: String, species: CreatureDefinition) -> void:
	uid = new_uid
	species_id = species.id
	hp = species.max_hp


func is_fainted() -> bool:
	return hp <= 0
