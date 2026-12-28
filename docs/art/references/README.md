# Master References

These images are **immutable**. Do not replace, modify, crop destructively or overwrite them without an explicit Product Owner request. What each one decides is in the [Visual Style Guide, section 1](../MONSTERBOUND_VISUAL_STYLE_GUIDE.md#1-official-visual-references).

## Character size (since 2026-12-29, G25)

| | Current | Before |
| :--- | :--- | :--- |
| Body proportions | Chubby, about **2.5 heads** tall, hair included | 4–5 heads |
| Size on screen | About **27%** of screen height (26 to 28%) | 15% |
| Camera angle | About **28°** downward | 22° |

This applies to all new work. The rules are STYLE-03 and STYLE-07 in the guide. The approved Aris sheets v01 keep the older proportions and still decide his face, hair, clothing and colours ([guide, section 1.4](../MONSTERBOUND_VISUAL_STYLE_GUIDE.md#14-reference-b-and-the-approved-aris-sheets)).

## Current images

| | MASTER_ENVIRONMENT_REFERENCE.png | MASTER_CHARACTER_REFERENCE.png | CHARACTER_IN_SCENE_REFERENCE.png |
| :--- | :--- | :--- | :--- |
| Role | Environment, without people or creatures | Character | Size on screen and camera angle only |
| Version | 2 | 2 | 1 |
| Size | 1920×1080 | 200×312 | 1672×941 |
| Colour profile | sRGB assumed (none embedded) | sRGB assumed (none embedded) | sRGB assumed (none embedded) |
| File size in Git | 725,429 B | 94,636 B | 1,795,952 B |
| SHA-256 of the file in Git | `8134eed684bfc8bcfdfd2aaa4579b1d0ed68f93e8e1dee7ec09a23774c59f853` | `af346c673c6c46eec2dae8b17f01d16d6e161ac4dc3c85a0bf6c107cf8860ca0` | `c28ab04b5ae12141d66fe7e16cc738cfe1434188aec074a9352f5e6137dc1370` |
| SHA-256 of the pixels | `b39ba5af36eab91377defe158835f2976bf2773a29036af6d3f01309fb43618f` | `a2d952e91ae063cbaef0faafeefaa503fd8abece2f17da6aa4ee696583b7b9b1` | `a5d58098fd35f501346c9420bf9569b7b1fd23b0a9caaa3beb69d14455299ce0` |

**Origin**
- **Environment:** rendered in Godot 4.7.2 (Mobile renderer) from `scenes/demo/world_view.tscn` at commit `2e0c1e6`, camera at x = 24, with the player and the professor removed. Nothing was drawn or retouched.
- **Character in scene:** the complete picture the Product Owner supplied on 2026-12-28. Its Content Credentials say it was made with ChatGPT. The pixels are unchanged; only the metadata block was left out.
- **Character:** cut from that picture (x 738 to 938, y 360 to 672) at its original resolution, without scaling or retouching.

## Archive

Version 1, used until 2026-12-29. Kept only to trace older assets such as Aris v01 and Embercub. Do not use these for new work.

| | [MASTER_ENVIRONMENT_REFERENCE_v01.png](archive/MASTER_ENVIRONMENT_REFERENCE_v01.png) | [MASTER_CHARACTER_REFERENCE_v01.png](archive/MASTER_CHARACTER_REFERENCE_v01.png) |
| :--- | :--- | :--- |
| Size | 1280×588 | 180×392 |
| Colour profile | sRGB assumed (none embedded) | Display P3 (embedded) |
| File size in Git | 1,205,280 B | 102,533 B |
| SHA-256 of the file in Git | `b871e7324fa6f92d782eb4c33ca3fc60aebba4b80687731e001680641905070b` | `e1e8a26871873ab52d73f5f34eb3ca5300a587ddc585755d7b027da88eb1dc0d` |
| SHA-256 of the pixels | `97f8aa4f57e974c1f24925f0dbcc1fbde68d6e92f6817fa7848ff766edfeb4a2` | `6876fd19cb00ee660e56820b482d65c8743d56cc27b80556fc9fc9654404fa1c` |

They are lossless conversions of the Product Owner's JPEG files, kept in [`docs/design/visual_references/`](../../design/visual_references/README.md). The character shows a red-and-white ball that must not be reproduced.

## Checking a copy

The Claude project folder adds a metadata block to images, so copies from there have another file checksum. Compare the pixel checksum instead: SHA-256 of the decoded RGB bytes, for example Pillow's `Image.open(path).tobytes()`.

## Known limitation

The character master is small, because the figure is only about 260 px tall in the supplied picture. If the Product Owner has a larger one, only the Product Owner decides whether it becomes the new master.
