# blood-md

A simple Markdown reader for Linux: open a file, read it. Written in
[Blood](https://github.com/anomalyco/blood) 0.0.28.

![A page with a code block, a table and a picture](docs/screenshot.png)

It shows headings, lists and task lists, tables, quotes and GitHub notes, highlighted code, local
pictures, emoji, simple HTML and front matter.

## Install

Download `blood-md-0.1.0-linux-x86_64.tar.gz` from the
[releases](https://github.com/wbruntra/blood-md/releases), then:

```sh
tar xzf blood-md-0.1.0-linux-x86_64.tar.gz
cd blood-md-0.1.0-linux-x86_64
./install.sh            # to ~/.local, with a menu entry
blood-md README.md      # or "Open with" in the file manager; `-` reads standard input
```

It is for 64-bit Intel and AMD, with glibc 2.38 or newer (Ubuntu 24.04 or later) and a Vulkan
driver. The installer names anything that your system lacks.

Colour emoji come from Noto Color Emoji (`fonts-noto-color-emoji` on Ubuntu).

## Build it yourself

You need:

- Blood 0.0.28
- Clang 19 or newer
- a Vulkan driver, and [wgpu-native](https://github.com/gfx-rs/wgpu-native) v29 in `/usr/local`
- the development packages for Wayland, XCB, xkbcommon, FreeType, HarfBuzz and Fontconfig

```sh
./install.sh            # builds, and installs to ~/.local/bin with a menu entry
```

`release.sh` makes the package for a release.

## Use it by default

To open Markdown files with it by default:

```sh
xdg-mime default blood-md.desktop text/markdown
```

## Keys

| Key | What it does |
|:----|:-------------|
| Arrows, Space, Page Up/Down, Home, End | Scroll |
| Ctrl `+` / `-` / `0` | Text size |
| Ctrl `C`, Ctrl `A`, Esc | Copy, select all, select nothing |
| Ctrl `D` | Dark or light (starts as the desktop is) |
| Alt Left, Backspace | Back to the document before |
| Ctrl `Q`, Ctrl `W` | Close |

Drag to select text; a double click takes a word, a triple click a paragraph, and Shift with a click
extends to there. Code is copied exactly, tabs included, and paragraphs without the line breaks of the
window.

Web links open in the browser, links to other Markdown files in the same window. The file is read
again when the window gets the focus back.

## What it doesn't do

- A selection can't be started on a link, only next to it.
- Footnotes and math show as written.
- Pictures from the web are not fetched, and SVG is not drawn; their descriptions show instead.

## The code

- `doc.blood` turns Markdown into a tree of blocks.
- `lay.blood` places every word, box and picture for a page width.
- `pick.blood` selects text and says what is copied.
- `letters.blood` finds emoji, and the scripts that need another font.
- `app.blood` paints what is in view and handles keys and links.
- `main.blood` is the window loop, files and pictures.

`patches/touchpad-momentum.patch` changes Blood's `ui` package so that a page keeps gliding when the
fingers leave the touchpad (Wayland only). `build.sh` applies it to a copy of Blood 0.0.28 in
`~/.cache/blood-md`; a plain `blood build` works too, without the gliding.

`blood test` runs the tests. `blood-md --shot page.png FILE` saves a picture without a window.

## License

[MIT](LICENSE). The patch changes code from Blood, which is MIT too, copyright Anomaly.
