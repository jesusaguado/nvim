# Neovim Configuration

Personal Neovim configuration using `lazy.nvim` as the plugin manager.

## Bookmarks (experimental, markit.nvim)

PyCharm-style bookmarks 1-9 (file:line), digit in the sign column, saved per
git root. Config: `lua/pluginmanager/plugins/markit.lua`.

| Key | Action |
|---|---|
| `<leader>m1..9` | set / move / remove bookmark N on this line |
| `<M-1..9>`, `<leader>1..9` | jump to bookmark N |
| `<C-e>` | Telescope list of project bookmarks |

Known gotchas:

- `:bdelete` on a bookmarked file drops its bookmarks (saved on next save/quit).
- `:cd` into another repo mixes both repos' bookmarks.
- Duplicates pile up when a line shifts; removing may need repeated presses.
- `:q!` after adding/removing lines above a bookmark leaves it off by that many.

## Requirements

### LaTeX

For LaTeX compilation with VimTeX, install TeX Live:

```bash
# Arch Linux - minimal
sudo pacman -S texlive-latex texlive-latexrecommended texlive-binextra

# Ubuntu/Debian
sudo apt install texlive-latex-recommended texlive-latex-extra latexmk

# macOS
brew install --cask mactex
```

**Required packages:**

- `latexmk` - compilation tool (used by VimTeX)
- `texlive-latex` - core LaTeX

**PDF viewer:** Zathura is configured as the default viewer:

```bash
# Arch Linux
sudo pacman -S zathura zathura-pdf-mupdf
```
