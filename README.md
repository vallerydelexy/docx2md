<img src="assets/lockup.png" alt="docx2md" width="480">

[![release](https://img.shields.io/github/v/release/vallerydelexy/docx2md?color=15202B)](../../releases)
[![license](https://img.shields.io/github/license/vallerydelexy/docx2md?color=15202B)](LICENSE)

A small window over [pandoc](https://pandoc.org): Word documents to Markdown
and back, with equations and figures intact.

![The docx2md window](assets/screenshot.png)

## Why

Converting a worksheet, a report or a thesis chapter usually loses the parts
that took the longest to write: the equations and the diagrams. docx2md keeps
them. Word equations come out as `$LaTeX$`, images come out as a `media/`
folder the Markdown links to, and going back puts native Word equations and
embedded pictures in the `.docx` again.

## What it does

**Word → Markdown**

- Layout-frame tables (the bordered boxes exam documents are built from) come
  out as plain paragraphs, so the question number stays a paragraph.
- Word's non-breaking space inside equations — `\text{~cm}` — becomes a real
  space: `$21\text{ cm}$`.
- Images go to `media/<document>-<name>.png` and the Markdown points there, so
  several documents can share one output folder without clobbering each other.
- Image width and height attributes are dropped: they are Word layout, not
  meaning.

**Markdown → Word**

- `$LaTeX$` becomes a native Word equation (`m:oMath`), `media/` images are
  embedded.
- Images resolve relative to the Markdown file, so the sibling `media/` folder
  needs no copying.

**Either direction, without switching modes** — pick, drop or name `.docx`
**or** `.md` files and the window follows them. A folder on the command line
converts everything in it:

```sh
docx2md.exe ..\documents          # -> ..\documents-md
docx2md.exe ..\documents-md       # -> ..\documents-md-docx
```

Output goes to the sibling `-md` / `-docx` folder unless you choose one.

## Install

1. Download `docx2md.exe` from the [releases page](../../releases) and run it —
   no installer, no Python, no Go.
2. Install [pandoc](https://pandoc.org/installing.html) 3.x. docx2md looks for
   it on `PATH`, then at `%LOCALAPPDATA%\Pandoc\pandoc.exe`, then wherever
   `PANDOC` points.

## Build from source

Needs [Lisette](https://lisette.run) (`lis`), Go 1.27+ and pandoc. The UI is
[MyGo](https://mygo.run), so the app is pure Go with no cgo:

```sh
lis test        # conversion tests, compared against the Python originals
release.cmd     # -> docx2md.exe with icon, version info and DPI manifest
build.cmd       # quick build with a console attached, for working on it
```

The tests convert the sample documents in `..\documents` and compare the output
byte for byte with `..\documents-md`, the Markdown the original Python tools
produced. They also check that the generated `.docx` really carries `m:oMath`
equations and embedded drawings.

## Layout

```
src/pandoc.lis       the engine: pandoc calls, the Lua filter, media handling
src/main.lis         the window: state, view, dialogs, the conversion task
src/pandoc.test.lis  engine tests against the Python reference output
src/main.test.lis    state tests: which files switch the direction
assets/              icon, lockup and social preview (see assets/README.md)
```

## Credits

- [pandoc](https://pandoc.org) does the actual reading and writing.
- [MyGo](https://mygo.run) draws the window.
- [Lisette](https://lisette.run) compiles the app.
- The mark is set in [JetBrains Mono](https://www.jetbrains.com/lp/mono/)
  ExtraBold and Bold, baked to outlines — SIL Open Font License 1.1.

## License

[MIT](LICENSE).
