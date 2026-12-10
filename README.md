To edit, run from terminal
```
latexmk -g -pdf -pvc -view=none -synctex=1 -interaction=nonstopmode -halt-on-error thesis.tex
```
The compiled thesis.pdf will update with each save while this command stays running.

If you're working with LaTeX Workshop installed on VSCode, you can jump from clicked line in source .tex file to location in thesis.pdf via `Ctrl+Alt+J` (Windows) or from clicked location in thesis.pdf to source with `Ctrl+click`