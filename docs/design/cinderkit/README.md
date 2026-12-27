# Cinderkit — Pixel Art Monster Concept Sheet

> **Not a style reference.** Pixel art conflicts with the [Visual Style Guide](../../art/MONSTERBOUND_VISUAL_STYLE_GUIDE.md). Kept unchanged until the Product Owner decides whether to redraw or remove it.

Original fire-element quadruped monster designed in classic Pokémon GBA/DS 2D pixel art style.

## Specs
- **Native Cell Size (1×):** `96×96` px (`384×96` for 4-frame horizontal sprite strips)
- **Baseline Alignment:** Ground baseline at `y = 88` across every view and frame
- **Palette:** 12 opaque colors + 1 transparent (binary alpha `{0, 255}`, zero anti-aliasing)
  - Charcoal ramp: `#19171B`, `#2C2B34`, `#413F4B`, `#605E6D`
  - Ember transition: `#54393B`, `#723E36`, `#943418`
  - Fire & glowing markings: `#BC3618`, `#E86222`, `#FBA932`, `#FFDE64`, `#FFF0B0`

## Assets

### Turnaround Concepts
| View | Native 1× (`96×96`) | Preview 4× (`384×384`) |
| :--- | :--- | :--- |
| **1. Front-facing** | [`cinderkit_01_front.png`](./cinderkit_01_front.png) | ![Front](./preview_4x/cinderkit_01_front_4x.png) |
| **2. Back-facing** | [`cinderkit_02_back.png`](./cinderkit_02_back.png) | ![Back](./preview_4x/cinderkit_02_back_4x.png) |
| **3. Side-facing** | [`cinderkit_03_side.png`](./cinderkit_03_side.png) | ![Side](./preview_4x/cinderkit_03_side_4x.png) |

### Animation References (`384×96` native, 4 × `96×96` frames)

#### 4. Idle Animation Reference
- Native 1×: [`cinderkit_04_idle_sheet.png`](./cinderkit_04_idle_sheet.png)
- Frames: `1` Neutral stance → `2` Breathing crouch → `3` Alert rise & flame flare → `4` Smooth settle

![Idle Animation](./preview_4x/cinderkit_04_idle_sheet_4x.png)

#### 5. Walking Animation Reference
- Native 1×: [`cinderkit_05_walk_sheet.png`](./cinderkit_05_walk_sheet.png)
- Frames: `1` Contact stride A → `2` Passing mid-stride A → `3` Contact stride B → `4` Passing mid-stride B

![Walking Animation](./preview_4x/cinderkit_05_walk_sheet_4x.png)
