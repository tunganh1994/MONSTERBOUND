# ARCHITECTURE OVERVIEW

## Architectural goals
- Domain rules remain testable without rendering or scene tree.
- Content is data-driven but validated.
- Systems communicate through explicit interfaces and events.
- One shared codebase for Windows, Android and iOS (ADR-0008).
- Platform-specific details stay behind adapters, created only when a feature needs one.
- Architecture scales by feature, not by one giant manager.

## Dependency sketch
```text
Presentation (Scenes / UI / Animation / Input)
             |
             v
Application (Use Cases / Coordinators)
             |
             v
Domain (Rules / Entities / Value Objects)
             ^
             |
Infrastructure (Save / Files / Repositories / Platform)
```

Infrastructure may implement interfaces required by Application/Domain; domain code must not import UI or concrete platform APIs.

## Feature boundaries
- World: movement, map, interaction, encounter trigger.
- Creatures: definitions, instances, growth, evolution.
- Battle: state, actions, rules, effects, AI. Follows the PvP-ready rules in ADR-0012.
- Capture: capture resolution and ownership transfer.
- Inventory: item definitions and runtime quantities.
- Quest: objectives, conditions and rewards.
- Dialogue: nodes, conditions, choices and localization.
- Save: serialization, validation, migration and recovery.

## Replaceable feature rules
Battle rules (including creature types), capture, wild AI and, later, growth are classes behind fixed interfaces, chosen in one place in Application. The core does not know what a type is. Details and save rules: [ADR-0013](../decisions/ADR/0013-replaceable-feature-rules.md).

## Cross-platform boundaries
Details and test requirements are in TDD section 9.

| Concern | Where it lives | Rule |
|---|---|---|
| Game rules | Domain | No OS checks, file access, input or screen size |
| Input | Presentation | Keyboard, mouse and touch become the same intents before reaching Application |
| Screen shape and safe area | Presentation | Layout reacts to size changes at runtime |
| Pause, resume, focus loss | Presentation receives the engine notification, Application decides | Domain never knows the app was paused |
| Save location | Infrastructure | `user://` only |
| Graphics settings | Project settings and presentation | May differ per platform; game rules may not |
| Native APIs (store, haptics, ...) | Infrastructure adapter | Only when a real feature needs it |

Godot already hides most platform differences. Do not wrap engine APIs that already work on all three platforms.

## Rules
- Stable IDs for all persistent entities.
- No direct UI-to-domain mutation bypassing application validation.
- No battle formulas inside UI scripts.
- No arbitrary cross-feature singleton access.
- Prefer explicit constructor/dependency injection where practical.
- Use signals/events for notifications, not hidden command execution.
