# pandoc-pptx.yazi

Bidirectional MD <-> PPTX conversion for [Yazi](https://github.com/sxyazi/yazi) using [Pandoc](https://pandoc.org/).

## Requirements

- [Yazi](https://github.com/sxyazi/yazi)
- [Pandoc](https://pandoc.org/)

## Installation

### Package manager

```sh
ya pkg add TharithaMurage/pandoc-pptx.yazi
```

### Manual

Clone this repository into your Yazi plugins directory:

```sh
# Windows
git clone https://github.com/TharithaMurage/pandoc-pptx.yazi %AppData%\yazi\config\plugins\pandoc-pptx.yazi

# Linux/macOS
git clone https://github.com/TharithaMurage/pandoc-pptx.yazi ~/.config/yazi/plugins/pandoc-pptx.yazi
```

## Setup

Add keybindings to your `keymap.toml`:

```toml
[[manager.prepend_keymap]]
on = ["c", "p"]
run = "plugin pandoc-pptx"
desc = "Convert MD↔PPTX"

[[manager.prepend_keymap]]
on = ["c", "P"]
run = "plugin pandoc-pptx -- 'C:/path/to/reference.pptx'"
desc = "Convert MD→PPTX with template"
```

- `c` then `p` converts using default Pandoc styling (no reference template).
- `c` then `P` uses a reference PPTX for branded slides. Update the path to your own template.

## Slide conventions

When writing Markdown for slides:

- `#` heading 1 creates a **title slide**
- `##` heading 2 creates a **content slide** heading
- `---` inserts a **manual slide break**

## How it works

**Markdown to PPTX** -- Hover over a `.md` or `.markdown` file and press the keybinding. Pandoc converts it to a `.pptx` file in the same directory. If a reference document is provided, the output uses that template's styling; otherwise Pandoc's default theme is used.

**PPTX to Markdown** -- Hover over a `.pptx` file and press the keybinding. Pandoc extracts the content to a `.md` file with `--wrap=none` and extracts any embedded media to the same directory.

## License

[MIT](LICENSE)
