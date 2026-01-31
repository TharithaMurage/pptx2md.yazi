# pptx2md.yazi

PPTX to Markdown conversion for [Yazi](https://github.com/sxyazi/yazi) using [pptx2md](https://github.com/ssine/pptx2md).

## Requirements

- [Yazi](https://github.com/sxyazi/yazi)
- [pptx2md](https://github.com/ssine/pptx2md) (`pip install pptx2md`)

## Installation

### Package manager

```sh
ya pkg add TharithaMurage/pptx2md.yazi
```

### Manual

Clone this repository into your Yazi plugins directory:

```sh
# Windows
git clone https://github.com/TharithaMurage/pptx2md.yazi %AppData%\yazi\config\plugins\pptx2md.yazi

# Linux/macOS
git clone https://github.com/TharithaMurage/pptx2md.yazi ~/.config/yazi/plugins/pptx2md.yazi
```

## Setup

Add a keybinding to your `keymap.toml`:

```toml
[[manager.prepend_keymap]]
on = ["c", "p"]
run = "plugin pptx2md"
desc = "Convert PPTX to Markdown"
```

## How it works

Hover over a `.pptx` file and press `c` then `p`. The plugin runs `pptx2md` to convert the presentation to a `.md` file in the same directory. Images are extracted to a `<basename>_img/` folder alongside the output.

## License

[MIT](LICENSE)
