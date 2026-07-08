# md2pdf

Convert markdown files to PDF from the command line. The PDF is written
to the directory you call the command from, no matter where the source
`.md` file lives.

```sh
md2pdf notes.md              # -> ./notes.pdf
md2pdf docs/a.md docs/b.md   # -> ./a.pdf ./b.pdf
```

## Dependencies

The script picks the best converter available:

1. **pandoc** (preferred, nicest output) — with a LaTeX engine (`xelatex`):

   ```sh
   sudo dnf install pandoc texlive-xetex   # Fedora
   ```

2. **Fallback** (no pandoc needed) — Python `Markdown` package + LibreOffice:

   ```sh
   sudo dnf install python3-markdown libreoffice-writer
   ```

If pandoc is installed it is used automatically; otherwise the script
falls back to python-markdown + LibreOffice headless.

## Install

Put the script somewhere on your `PATH` and make it executable:

```sh
cp md-to-pdf.sh ~/.local/bin/
chmod +x ~/.local/bin/md-to-pdf.sh
```

Then add a short alias to your shell config (`~/.zshrc` or `~/.bashrc`):

```sh
alias md2pdf='md-to-pdf.sh'
```

Reload your shell (`source ~/.zshrc`) and you're set.

Alternatively, symlink instead of copying so updates to the repo take
effect immediately:

```sh
ln -s "$(pwd)/md-to-pdf.sh" ~/.local/bin/md-to-pdf.sh
```
