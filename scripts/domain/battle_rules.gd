class_name BattleRules
extends RefCounted
## Provisional battle and capture formulas (combat spec: docs/design/COMBAT_SPEC.md).
## All results are whole numbers so that every platform gets the same outcome.

const SAME_TYPE_BONUS := 1.25
const CRITICAL_CHANCE := 0.06
const CRITICAL_FACTOR := 1.5
const MIN_ROLL := 0.85
const MIN_CAPTURE_CHANCE := 5


static func damage(
	move: MoveDefinition, attacker: CreatureDefinition, defender: CreatureDefinition,
	catalog: ContentCatalog, critical: bool, roll: float
) -> int:
	var amount := move.power * float(attacker.attack) / defender.defense * 0.3 + 2.0
	if move.type in attacker.types:
		amount *= SAME_TYPE_BONUS
	if critical:
		amount *= CRITICAL_FACTOR
	amount *= catalog.effectiveness(move.type, defender) * roll
	return maxi(1, floori(amount))


## Percent. Full HP gives a quarter of the species rate, nearly fainted gives all of it.
static func capture_chance(target: CreatureInstance, species: CreatureDefinition) -> int:
	var missing := 1.0 - float(target.hp) / species.max_hp
	return clampi(roundi(species.capture_rate * (0.25 + 0.75 * missing)), MIN_CAPTURE_CHANCE, 100)
