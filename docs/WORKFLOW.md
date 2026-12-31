# DEVELOPMENT WORKFLOW

## Roles
- Product Owner (you): approves scope, priorities and major decisions.
- Nexus: product/game/technical architecture, planning, Asset Specifications, initial images, and review when needed. Nexus is ChatGPT.
- Claude Code: Lead Developer and Asset Reviewer. Repository inspection, implementation, Godot integration, tests and documentation updates.
- Antigravity: Art Production (Asset Producer), from approved initial images.

## AI collaboration

What each agent may and may not do is in [AGENTS.md](../AGENTS.md#roles-and-boundaries-c14-to-c19). ChatGPT writes Asset Specifications and makes the initial images; it is otherwise called only when needed. No agent accepts its own work.

| Work | Claude | ChatGPT | Antigravity | Review rounds |
|---|---|---|---|---|
| Small bug, ordinary code, documentation | Does it | No | No | 0 |
| Architecture, data model, save format | Proposes and does it | Reviews | No | 1, at most 2 |
| Game-ready assets: sprites, textures, 3D models, rigs, animation assets | Reviews it (see [Asset pipeline](#asset-pipeline)); integrates it after approval | Writes the specification; reviews only on escalation | Does it, from the approved initial image | 1, at most 2 |
| Initial images: concept and first key image (C19) | Reviews it when it is submitted for review | Does it | No | 1, at most 2 |
| Shaders (outline, cel shading), rendering, lighting, materials in Godot | Does it | Reviews the visual result with the Product Owner | Supplies material inputs and asset parameters | 1 |
| Choosing a tool or method | Summarizes | If it affects architecture | Researches | 1 |
| Before a release | Does it and tests | Reviews | If visuals changed | 1 |

1. A task that needs more than one agent gets `docs/handoffs/T-xxx_<name>/task.md`, copied from [COLLAB_TASK_TEMPLATE.md](handoffs/COLLAB_TASK_TEMPLATE.md). Small tasks do not. Take the next free number from [TASKS](planning/TASKS.md); T-004 was used twice by mistake, so name those two together with their asset ID.
2. Each called agent writes its own `<agent>_report.md` there, at most 40 lines: proposal, reasons with decision IDs, risks, open questions.
3. Claude summarizes in `task.md`. The Product Owner decides.
4. Each decision becomes its own row with an ID in the Decision Register, linked to an ADR when it is architectural.

### Required reading by task type

Every task: [AGENTS.md](../AGENTS.md) and the related rows of the [Decision Register](decisions/DECISION_REGISTER.md). Then read everything in the matching row. If a listed document is missing or unreadable, stop and write `MISSING_CONTEXT`. Other documents are optional.

| Task type | Required |
|---|---|
| Small bug, ordinary code | The [TDD](technical/TDD.md) sections it touches |
| Architecture, data model, save format | [ARCHITECTURE](architecture/ARCHITECTURE.md), [TDD](technical/TDD.md), related [ADRs](decisions/ADR/), related [GDD](design/GDD.md) sections |
| Creating or changing images | [Visual Style Guide](art/MONSTERBOUND_VISUAL_STYLE_GUIDE.md) with its pre-flight checklist, the applicable [references](art/references/), and the registry for the asset: [character](art/CHARACTER_ASSET_REGISTRY.md), [creature](art/CREATURE_ASSET_REGISTRY.md) or [environment](art/ENVIRONMENT_ASSET_REGISTRY.md) |
| Shaders, rendering, lighting | [Visual Style Guide](art/MONSTERBOUND_VISUAL_STYLE_GUIDE.md) and its [references](art/references/), [ADR-0002](decisions/ADR/0002-renderer-selection.md), [ADR-0009](decisions/ADR/0009-clean-line-art-direction.md), [ADR-0011](decisions/ADR/0011-hybrid-2d-sprite-first.md), related [TDD](technical/TDD.md) sections |
| 2D sprite animation | Everything for images, plus the [walk animation guide](art/WALK_ANIMATION_GUIDE.md) (Vietnamese), the asset's `task.md`, [ADR-0011](decisions/ADR/0011-hybrid-2d-sprite-first.md) and [TDD](technical/TDD.md) section 7.1 |
| 3D model (environment and props only, G29) | Everything for images, plus [ADR-0009](decisions/ADR/0009-clean-line-art-direction.md), [ADR-0011](decisions/ADR/0011-hybrid-2d-sprite-first.md) and [TDD](technical/TDD.md) section 7 |
| Reviewing a delivered asset | The asset's `task.md`, manifest and files, and sections 3 and 7 of the [Visual Style Guide](art/MONSTERBOUND_VISUAL_STYLE_GUIDE.md) |
| Story, game design | [GDD](design/GDD.md) and [STORY_DESIGN_GUIDE](design/STORY_DESIGN_GUIDE.md) |
| New milestone | The full list in [CLAUDE.md](../CLAUDE.md), section "Document authority" |

### Approval

1. Every repository change goes through a pull request into the shared branch, `claude/project-thread-g454ap`. The Product Owner merging it approves exactly the files and commit in that pull request.
2. No AI merges, pushes to the shared branch, or changes its protection rules.
3. A commit author name is not proof of approval. Agents sometimes commit under the Product Owner's name.
4. Approval for anything outside the repository, such as deleting local files, installing tools or spending money, is recorded in `task.md`.
5. Scan for secrets and personal data before adding new files, because the repository is public.

Known limit: branch protection blocks direct pushes. It cannot stop an agent that uses the Product Owner's GitHub access from merging, so rule 2 still depends on the agents.

### Asset pipeline

Roles and states come from the Product Owner (C17, C18, C19). The working rules below them are Claude's proposals and take effect when the Product Owner merges them.

```text
PROPOSED → IN_PRODUCTION → READY_FOR_REVIEW → REVIEW_PASSED → APPROVED → INTEGRATED
                           READY_FOR_REVIEW → REVISION_REQUIRED → READY_FOR_REVIEW
```

| State | Set by | Meaning |
|---|---|---|
| `PROPOSED` | Nexus | The specification is written |
| `IN_PRODUCTION` | The producer: ChatGPT for the initial image, Antigravity for the rest | The Product Owner has given the go-ahead for this specification |
| `READY_FOR_REVIEW` | The producer | Files, self-check and, for game assets, the manifest are delivered in `review/` |
| `REVISION_REQUIRED` | Claude | Specific faults are listed; only those are redone |
| `REVIEW_PASSED` | Claude | The review result is `PASS`; waits for the Product Owner |
| `APPROVED` or `REJECTED` | Product Owner only | An agent only records the decision, with its words and date |
| `INTEGRATED` | Claude | The Product Owner accepted the result in the game |

**Working rules**

1. Each deliverable has one `docs/handoffs/T-xxx_<name>/task.md`, copied from [ASSET_TASK_TEMPLATE.md](handoffs/ASSET_TASK_TEMPLATE.md). It holds the specification, the state and the review rounds. There is no second registry: the asset's `metadata.json` and the existing registries keep their five status values ([mapping](art/ASSET_NAMING_CONVENTION.md#metadatajson)).
2. Claude reads only the task file, the manifest and the delivered files, never another agent's conversation. If the specification is missing something, the answer is `MISSING_CONTEXT`, not a guess.
3. Review order: technical checks and a trial import into Godot first, then the images. If the technical checks fail, stop there and return the list.
4. A revision names the exact cells or details. Cells that were not listed must stay pixel-identical, so the next round checks only what changed.
5. After two `REVISION_REQUIRED` rounds, stop and tell the Product Owner. Call Nexus if the cause is the specification.
6. After `REVIEW_PASSED` the Product Owner may also ask for changes: the state goes back to `REVISION_REQUIRED`. A fault found after `APPROVED` starts a new version; the approved file is never overwritten.
7. Merging a pull request whose files are in `review/` only puts them in the repository. It is not art approval. Art approval is an explicit statement naming the asset and version, or merging a pull request that states it moves that version to `approved/`.
8. Only one agent writes the task file at a time (C4): Nexus's text is placed there by the agent that opens the task, the producer writes the delivery section, Claude writes the review section.
9. Each review records the round number and Claude's tokens if the tool shows them. Otherwise write `not available`; never estimate.
10. The initial image goes through the states first. Antigravity starts only after the Product Owner has approved that image, and the approval covers only that image (C15). Trial import and the manifest do not apply to it.
11. If ChatGPT cannot place a file in the repository, the Product Owner uploads it to the asset's folder, or gives it to Claude to put in a pull request unchanged.

### Limits

Starting limits, to adjust after the first asset task: ChatGPT 2 calls per task (one specification, one escalation), Antigravity 2 review calls per task. Image generation is not counted for either. At a limit, stop, record the state in `task.md` and tell the Product Owner. Never switch to a paid API without approval.

## Change loop
1. Product Owner describes desired outcome.
2. Nexus converts it into requirements, acceptance criteria and technical constraints.
3. Claude inspects repository and proposes implementation.
4. Product Owner approves plan.
5. Claude implements and tests.
6. Product Owner reviews the result.
7. Nexus reviews architecture/quality and recommends next increment.
8. The Product Owner merges the accepted pull request (see [Approval](#approval)).

## Git recommendation
- `claude/project-thread-g454ap`: the shared branch. Start from it and open pull requests into it. There is no `main` or `develop` branch.
- One short-lived branch per task, for example `claude/<name>`, `chatgpt/<name>` or `antigravity/<name>`.
- Commit small coherent changes.

For a solo project, keep branching lightweight; do not add process overhead without value.
