# DEVELOPMENT WORKFLOW

## Roles
- Product Owner (you): approves scope, priorities and major decisions.
- Nexus: product/game/technical architecture, specification and review. Nexus is ChatGPT in the Architect role.
- Claude Code: Lead Developer. Repository inspection, implementation, Godot integration, tests and documentation updates.
- Antigravity: Art Production.

## AI collaboration

What Claude and Antigravity may and may not do is in [AGENTS.md](../AGENTS.md#roles-and-boundaries-c14-c15-c16). ChatGPT is the Architect, called only when needed. No agent accepts its own work.

| Work | Claude | ChatGPT | Antigravity | Review rounds |
|---|---|---|---|---|
| Small bug, ordinary code, documentation | Does it | No | No | 0 |
| Architecture, data model, save format | Proposes and does it | Reviews | No | 1, at most 2 |
| Creating or changing images, 3D models, textures, rigs, animation assets | Checks it with the Style Guide checklist and in Godot; integrates it after approval | No | Does it | 1 |
| Shaders (outline, cel shading), rendering, lighting, materials in Godot | Does it | Reviews the visual result with the Product Owner | Supplies material inputs and asset parameters | 1 |
| Choosing a tool or method | Summarizes | If it affects architecture | Researches | 1 |
| Before a release | Does it and tests | Reviews | If visuals changed | 1 |

1. A task that needs more than one agent gets `docs/handoffs/T-xxx_<name>/task.md`, copied from [COLLAB_TASK_TEMPLATE.md](handoffs/COLLAB_TASK_TEMPLATE.md). Small tasks do not.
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
| Shaders, rendering, lighting | [Visual Style Guide](art/MONSTERBOUND_VISUAL_STYLE_GUIDE.md) and its [references](art/references/), [ADR-0002](decisions/ADR/0002-renderer-selection.md), [ADR-0010](decisions/ADR/0010-3d-cel-shaded-characters.md), related [TDD](technical/TDD.md) sections |
| 3D model, animation | Everything for images, plus [ADR-0010](decisions/ADR/0010-3d-cel-shaded-characters.md) and [TDD](technical/TDD.md) section 7.1 |
| Story, game design | [GDD](design/GDD.md) and [STORY_DESIGN_GUIDE](design/STORY_DESIGN_GUIDE.md) |
| New milestone | The full list in [CLAUDE.md](../CLAUDE.md), section "Document authority" |

### Approval

1. Every repository change goes through a pull request into the shared branch, `claude/project-thread-g454ap`. The Product Owner merging it approves exactly the files and commit in that pull request.
2. No AI merges, pushes to the shared branch, or changes its protection rules.
3. A commit author name is not proof of approval. Agents sometimes commit under the Product Owner's name.
4. Approval for anything outside the repository, such as deleting local files, installing tools or spending money, is recorded in `task.md`.
5. Scan for secrets and personal data before adding new files, because the repository is public.

Known limit: branch protection blocks direct pushes. It cannot stop an agent that uses the Product Owner's GitHub access from merging, so rule 2 still depends on the agents.

### Limits

Starting limits, to adjust after T-001: ChatGPT 2 calls per task, Antigravity 2 review calls per task (image generation not counted). At a limit, stop, record the state in `task.md` and tell the Product Owner. Never switch to a paid API without approval.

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
- `main`: stable, reviewed state.
- `develop`: integration branch if the project benefits from it.
- `feature/<short-name>`: isolated work.
- Commit small coherent changes.
- Do not merge unreviewed large changes directly into `main`.

For a solo project, keep branching lightweight; do not add process overhead without value.
