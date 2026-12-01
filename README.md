# sml-syntax

Standard ML (SML '97) syntax highlighting for **Neovim / Vim** and **VS Code**.

| Path       | What it is                                            |
| ---------- | ----------------------------------------------------- |
| `syntax/`, `ftdetect/` | Neovim / Vim plugin (repo root, so plugin managers can install it directly) |
| `vscode/`  | VS Code extension (TextMate grammar)                  |
| `test/sample.sml` | A file that exercises every highlighting rule  |

## What gets highlighted

- Nested block comments `(* (* *) *)`, including SML's rule that `(*)` opens a comment, plus `TODO` / `FIXME` / `XXX` / `NOTE`
- Strings with every SML escape (`\n \t \" \\ \^C \ddd \uXXXX`), multi-line formatting gaps (`\  \`), and invalid escapes marked as errors
- Character literals `#"a"`, `#"\n"`
- Integers, `~` negatives, hex `0x`, words `0w` / `0wx`, reals `3.14`, `1e10`, `~2.5E~3`
- Core and module keywords; `andalso orelse div mod o` as word operators
- Names being declared by `fun`, `val`, `type` / `datatype` / `eqtype` / `abstype` / `withtype`, `structure` / `signature` / `functor` and `exception`
- Type variables `'a`, `''a`; built-in types (`int`, `string`, `list`, `option`, ...); `true false nil NONE SOME LESS EQUAL GREATER`
- Structure qualifiers (`List.map`), record selectors (`#1`, `#name`), the `_` wildcard, capitalised constructors and symbolic operators

## Neovim

**lazy.nvim**

```lua
{ "BroLore/sml-syntax", lazy = false }
```

**Native packages**

```bash
git clone https://github.com/BroLore/sml-syntax ~/.local/share/nvim/site/pack/plugins/start/sml-syntax
```

(For Vim, clone into `~/.vim/pack/plugins/start/` instead. Works in Vim 8.2+.)

Neovim already recognises `*.sml` and `*.sig`; this plugin adds `*.fun` and
replaces the built-in `syntax/sml.vim`. The built-in ftplugin and indent script
stay active (comments, `gc`, matchit, indentation). Check it's active with
`:echo b:current_syntax` in an SML buffer.

> If nvim-treesitter has its `sml` parser installed with highlighting enabled,
> tree-sitter takes over and this plugin is not used. Disable it for SML with
> `highlight = { enable = true, disable = { "sml" } }`.

## VS Code

Install **Standard ML Syntax** (`BroLore.sml-syntax`) from the Marketplace:

```bash
code --install-extension BroLore.sml-syntax
```

Or build it from source:

```bash
cd vscode
npx @vscode/vsce package
code --install-extension sml-syntax-*.vsix
```

## License

MIT
