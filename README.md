# Neovim Configuration

Personal Neovim configuration using `lazy.nvim` as the plugin manager.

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
