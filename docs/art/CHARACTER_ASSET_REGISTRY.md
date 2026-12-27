# Character Asset Registry

One record per character. Visual rules are in [MONSTERBOUND_VISUAL_STYLE_GUIDE.md](MONSTERBOUND_VISUAL_STYLE_GUIDE.md); filenames follow [ASSET_NAMING_CONVENTION.md](ASSET_NAMING_CONVENTION.md).

**Status values:** `Missing` · `Draft` · `In review` · `Approved` · `Retired`. Only the Product Owner sets `Approved`.

## Overview

| ID | Name | Role | Region | Overall status |
| :--- | :--- | :--- | :--- | :--- |
| CHAR-001 | Aris (provisional name) | Main character | Not assigned | Draft: identity reference supplied, no production asset approved |

## CHAR-001 — Aris

| # | Item | Status | File or note |
| :--- | :--- | :--- | :--- |
| 1–4 | ID, name, role, region | Draft | See overview |
| 5 | Identity reference | Supplied by Product Owner | [`aris_primary_style_reference.jpg`](../design/visual_references/characters/aris_primary_style_reference.jpg) |
| 6 | Full-body front view | Missing | |
| 7 | Three-quarter view | Missing | The reference is close to this angle, but posed and only 180×392 px |
| 8 | Side view | Missing | |
| 9 | Back view | Missing | |
| 10 | Expression sheet | Missing | |
| 11 | Outfit and accessory sheet | Missing | |
| 12 | Color palette | Draft | Below |
| 13 | Asset metadata | Draft | [`visual_references/README.md`](../design/visual_references/README.md) |
| 14 | Approval status | Draft | Final look not approved (ADR-0010) |

### Identity traits (Aris only)

- Dark navy hair with a cyan streak at the front; warm amber eyes.
- Orange scarf with two tail ends.
- Teal explorer jacket with cream rolled cuffs; cream shirt; brown belt with a gold square buckle.
- Navy trousers with a cream patch on his right knee.
- Brown boots with orange cuffs and cream soles.
- Brown crossbody satchel on his right hip, strap over his left shoulder. **Closed:** the red-and-white ball in the reference must not be reproduced (guide section 1.3).

### Palette

sRGB, sampled from the reference. The reference file is stored in Display P3; convert it to sRGB before sampling.

| Part | Base | Shadow |
| :--- | :--- | :--- |
| Hair | `#333F7B` | `#1B2558` |
| Hair streak | `#73ADDF` | `#188CBD` |
| Skin | `#FFD1B2` | `#CC7969` |
| Scarf, boot cuffs | `#FF8C24` | `#B54B23` |
| Jacket | `#15928A` | `#006073` |
| Shirt, cuffs, knee patch | `#F4E9D3` | `#C3BAB3` |
| Trousers | `#31375B` | `#1E264D` |
| Boots | `#A66434` | `#573220` |
| Satchel | `#8F5321` | `#4A332D` |
| Buckle | `#EEB02B` | — |

## Not registered

- The professor and the creatures visible in Reference A are early prototype figures without approved designs. They receive IDs when the Product Owner decides to develop them.
- `docs/design/cinderkit/` holds a creature in pixel art. That format conflicts with the guide, so it is not a style reference and not a production asset. The Product Owner has not decided whether to redraw or remove it.

## Template for a new character

```text
ID: CHAR-___
English name:
Role:
Region:
Identity reference:
Views (front / three-quarter / side / back):
Expression sheet:
Outfit and accessory sheet:
Color palette (base / shadow, sRGB):
Metadata (tool, date, author, source images, licence, file size):
Approval status:
```
