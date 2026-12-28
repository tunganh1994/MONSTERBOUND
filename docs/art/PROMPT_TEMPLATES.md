# Prompt Templates

For image tools, including those that cannot read this repository. The prompts condense [MONSTERBOUND_VISUAL_STYLE_GUIDE.md](MONSTERBOUND_VISUAL_STYLE_GUIDE.md) so they work when pasted alone. If they ever differ, the guide wins and the prompt must be corrected.

## Before every run

1. Complete the [pre-flight checklist](MONSTERBOUND_VISUAL_STYLE_GUIDE.md#8-visual-generation-pre-flight-checklist-mandatory) and write the summary. A tool that cannot read this repository relies on the person or AI preparing the prompt to do this.
2. Attach the actual reference images. Never use text alone, and never substitute another image.
   - **Image A, environment:** `docs/art/references/MASTER_ENVIRONMENT_REFERENCE.png`
   - **Image B, character:** `docs/art/references/MASTER_CHARACTER_REFERENCE.png`
   - **Image C, Aris only:** the approved front view, `assets/art/characters/region_01/CHAR-001_ARIS/approved/CHAR-001_ARIS_front_v01.png`
3. For Aris, use Image B for style and body shape, and Image C for identity (face, hair, clothing, colours). Image C still has the older 4-head proportions; do not copy them. For anyone else, use Image B as a **style reference only**, never in a face or character slot.
4. For Scenario, first follow the [import checklist](../design/templates/scenario_import_checklist.md). Do not claim an upload that did not happen.
5. Save results in the asset's `concept/` or `review/` folder and update `metadata.json` and the registry.
6. Review results with [guide section 7](MONSTERBOUND_VISUAL_STYLE_GUIDE.md#7-review-checklist-for-every-asset).

## 1. Shared style block (start every prompt with this)

```text
You are drawing art for MONSTERBOUND, an original game. Style: Cute Stylized Anime Fantasy characters in a 3D Cel-Shaded Environment. Every image must look made by the same artist.

Image A (lakeside meadow) is the style reference for environments only. Image B (chubby young adventurer with orange scarf) is the style reference for characters, their proportions, linework and shading. Ignore its background.

- Clean, smooth, warm near-black outlines of even thickness, strong around the figure. Few, thinner interior lines.
- Cel shading: flat base colour, one crisp shadow shape, few highlights. Shadows shift in hue, they do not turn grey.
- Vibrant but balanced colours, neither noisy nor washed out.
- Rounded, simple, slightly exaggerated shapes. A few large details, matte materials.

Never: photorealism, pixel art, low-poly, realistic or mature anime, super-deformed figures under 2 heads tall, painterly shading, glossy plastic 3D, glow around figures, sketchy lines, text, watermark, or anything from Pokemon or another existing franchise. Never draw a red-and-white ball.
```

## 2. Aris (CHAR-001)

```text
Draw Aris with the body shape of Image B and the exact identity in Image C: dark navy hair with a cyan streak at the front, large amber eyes, orange scarf with two tails, teal explorer jacket with cream cuffs, cream shirt, brown belt with gold buckle, navy trousers with a cream patch on his right knee, brown boots with orange cuffs, brown satchel on his right hip with the strap over his left shoulder. The satchel is closed.

Chubby and cute, about 2.5 heads tall including the hair: very large head, round cheeks, large eyes, tiny nose, simple mouth, short compact body, short thick limbs, rounded hands, large boots, five fingers on each hand.

VIEW: [front / three-quarter / exact side / exact back]
POSE: [neutral standing, arms slightly away from the body, legs slightly apart, head, body and eyes facing the same way]
BACKGROUND: plain flat light grey, no shadow, full figure, nothing cropped.
```

## 3. Any other person

```text
Draw [NAME], a new original character. Use Image B for drawing style only: give this character a different face, hair and outfit. Do not use navy hair with a cyan streak, an orange scarf, a teal jacket, a cream knee patch, orange boot cuffs or a brown crossbody satchel.

Chubby and cute, about 2.5 heads tall including the hair: very large head, round cheeks, large expressive eyes, tiny nose, simple mouth, short compact body, short thick limbs, rounded hands, five fingers on each hand.

ROLE AND PERSONALITY: [...]
FACE AND EYES: [...]
HAIR: [...]
OUTFIT, three to five main colours with one accent: [...]
ACCESSORIES: [...]
VIEW: [front / three-quarter / exact side / exact back]
POSE: [neutral standing, arms slightly away from the body, legs slightly apart, head, body and eyes facing the same way]
BACKGROUND: plain flat light grey, no shadow, full figure, nothing cropped.
```

## 4. Creature

```text
Draw [NAME], a fully original fantasy creature that does not resemble any existing franchise creature. Use Image B for linework, shading and colour only.

Clear silhouette, one main idea, two or three main colours plus one accent, stylized but believable anatomy.

IDEA: [...]
BODY AND SIZE: [...]
COLOURS: [...]
VIEW: [front / three-quarter / exact side / exact back], neutral standing pose
BACKGROUND: plain flat light grey, no shadow, nothing cropped.
```

## 5. Environment

```text
Design [PLACE OR OBJECT] for the world shown in Image A. Stylized 3D fantasy with rounded, exaggerated shapes and dark outlines on near objects. Trees are clusters of large rounded leaf masses, rocks are smooth simple lumps, water is clear strong blue with simple white marks, shadows on grass are deep green. No people or creatures.

CONTENT: [...]
TIME OF DAY: [bright daylight]
CAMERA: [wide view, about 28 degrees from above, clear foreground, midground and background]
```

## Follow-up line for more views of the same character

```text
Same character as the attached approved front view. Keep face, hair, clothes, colours, proportions and accessory side identical. Same height and scale. Change only the view: [exact side / exact back / three-quarter].
```
