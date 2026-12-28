class_name Party
extends RefCounted
## The creatures travelling with the player. The first healthy one enters battle.

const MAX_SIZE := 6

var members: Array[CreatureInstance] = []


func is_full() -> bool:
	return members.size() >= MAX_SIZE


func add(creature: CreatureInstance) -> bool:
	if is_full() or find(creature.uid) != null:
		return false
	members.append(creature)
	return true


func find(uid: String) -> CreatureInstance:
	for member in members:
		if member.uid == uid:
			return member
	return null


func first_healthy() -> CreatureInstance:
	for member in members:
		if not member.is_fainted():
			return member
	return null


func move_to_front(uid: String) -> bool:
	var member := find(uid)
	if member == null:
		return false
	members.erase(member)
	members.push_front(member)
	return true


func heal_all(catalog: ContentCatalog) -> void:
	for member in members:
		member.hp = catalog.creatures[member.species_id].max_hp
