## Local running and editing

To edit, run from terminal
```
latexmk -g -pdf -pvc -view=none -synctex=1 -interaction=nonstopmode -halt-on-error thesis.tex
```
The compiled thesis.pdf will update with each save while this command stays running.

If you're working with LaTeX Workshop installed on VSCode, you can jump from clicked line in source .tex file to location in thesis.pdf via `Ctrl+Alt+J` (Windows) or from clicked location in thesis.pdf to source with `Ctrl+click`

## Sync with Overleaf

This uses Overleaf's premium GitHub synchronization feature.

1. In Overleaf, link your GitHub account in Account Settings.
2. Choose **New Project → GitHub Repo** and select
   `afernez/fernez-umd-thesis`.
3. In the imported project, set the main document to `thesis.tex` and
   the compiler to **pdfLaTeX**. Overleaf uses its own TeX Live environment;
   `flake.nix` and `flake.lock` are for local builds.

**WSL → Overleaf:** Commit your local edits and run `git push`. In
Overleaf, open the project's **GitHub** sync panel and pull the changes.

**Overleaf → WSL:** Push the Overleaf edits from the same GitHub panel,
then run `git pull --ff-only` in your local repo before editing.

Saving in VS Code rebuilds the local PDF when `latexmk` is watching;
it does not sync files to Overleaf. To avoid merge conflicts, sync
before switching editors.