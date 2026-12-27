# Master References

These two images are **immutable**. Do not replace, modify, crop destructively or overwrite them. What each one decides is in the [Visual Style Guide, section 1](../MONSTERBOUND_VISUAL_STYLE_GUIDE.md#1-official-visual-references).

| | MASTER_ENVIRONMENT_REFERENCE.png | MASTER_CHARACTER_REFERENCE.png |
| :--- | :--- | :--- |
| Role | Environment | Character |
| Size | 1280×588 | 180×392 |
| Colour profile | sRGB assumed (none embedded) | Display P3 (embedded) |
| File size in Git | 1,205,280 B | 102,533 B |
| SHA-256 of the file in Git | `b871e7324fa6f92d782eb4c33ca3fc60aebba4b80687731e001680641905070b` | `e1e8a26871873ab52d73f5f34eb3ca5300a587ddc585755d7b027da88eb1dc0d` |
| SHA-256 of the pixels | `97f8aa4f57e974c1f24925f0dbcc1fbde68d6e92f6817fa7848ff766edfeb4a2` | `6876fd19cb00ee660e56820b482d65c8743d56cc27b80556fc9fc9654404fa1c` |

**Origin:** the Product Owner supplied both as JPEG (`3906.jpg` and `3907.jpg`). The PNG files are lossless conversions: every pixel and the colour profile are identical to the JPEG sources kept in [`docs/design/visual_references/`](../../design/visual_references/README.md). For the character, the source is the less compressed copy of the same picture.

**Checking a copy:** the Claude project folder adds a metadata block to images, so copies from there have another file checksum. Compare the pixel checksum instead: SHA-256 of the decoded RGB bytes, for example Pillow's `Image.open(path).tobytes()`.

**Known limitations**
- The character reference is small. If the Product Owner has a larger original, only the Product Owner decides whether it becomes the new master.
- It shows a red-and-white ball that must not be reproduced; see section 1.3 of the guide.
