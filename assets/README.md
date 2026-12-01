# Assets

The mark is **md**, set in [JetBrains Mono](https://www.jetbrains.com/lp/mono/)
ExtraBold (mark) and Bold (wordmark), baked to outlines so no font is needed to
open or render the files. The letters run past the bottom edge of the tile: the
canvas itself is their cut.

| File | What it is |
| :--- | :--- |
| `icon.svg` | the app icon, master: ink tile, letters reversed out, cut by the bottom edge |
| `icon-mono.svg` | one-colour version: pure black tile, white letters |
| `icon-light.svg` | reversed for dark backgrounds: white tile, ink letters |
| `icon.ico` | Windows/explorer icon, 16, 24, 32, 48, 64, 128 and 256 px |
| `icon-16…1024.png` | the icon at each size the desktop and the stores ask for |
| `lockup.svg`, `lockup.png` | icon beside the `docx2md` wordmark, for README headers |
| `social-preview.png` | 1280 × 640 card for the GitHub repository preview |
| `screenshot.png` | the window, for the README |

## Colour

Mono only: ink `#15202B`, paper `#FFFFFF`, muted text `#5A6572` on the social
card. No accent colour, so the mark sits quietly next to other tools.

## Type licence

JetBrains Mono is licensed under the SIL Open Font License 1.1, which allows
drawing with it, including in a logo. The outlines here are flattened to paths;
they are artwork, not a font.

## Regenerating

The masters are plain SVG with the letters already baked — edit them directly
for small changes. Re-deriving the letters from the font (weights, tracking,
how deep the baseline is cut) was done with `fontTools`; see the history of this
file for the parameters: ExtraBold for the mark, tracking −40 units on a 600
unit advance, 200 units wide inside the 256 grid, baseline 63 units below the
tile's bottom edge.
