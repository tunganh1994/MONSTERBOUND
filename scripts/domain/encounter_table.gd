class_name EncounterTable
extends RefCounted
## Which wild creatures live in an area and how often they appear.

var id: String
## Distance in tall grass after a battle in which nothing appears.
var safe_distance: float
var chance_per_metre: float
## Species id -> weight.
var weights: Dictionary[String, int] = {}


func appears(distance: float, rng: RandomNumberGenerator) -> bool:
	return rng.randf() < 1.0 - pow(1.0 - chance_per_metre, distance)


func pick(rng: RandomNumberGenerator) -> String:
	var total := 0
	for weight: int in weights.values():
		total += weight
	var roll := rng.randi_range(1, total)
	for species in weights:
		roll -= weights[species]
		if roll <= 0:
			return species
	return ""
