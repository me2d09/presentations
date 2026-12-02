# AGENTS.md

## Project
Standalone talks as Quarto revealjs slides, one folder per talk. The repo is served as is by
GitHub Pages at <https://slides.cermak.science/FOLDER/>. There is no CI: what is committed is what is published.

- `FOLDER/NAME.qmd`           source of the talk
- `FOLDER/presentation.html`  rendered slides, `FOLDER/index.html` rendered handout
- `FOLDER/NAME_files/`        rendered libraries
- `shortcodes/qrcode.lua`     `{{< qrcode URL >}}`, shared by the talks (`shortcodes: [../shortcodes/qrcode.lua]`)

## Commands
- Render one talk: `quarto render FOLDER/NAME.qmd`

## Conventions
- Rendered output is committed: after every change re-render and commit source and output together
- Render only the talk you are working on; leave the output of older talks alone
- Talks are in English, code and comments too
- Join link on the first slide: `https://slides.cermak.science/FOLDER/presentation.html`
- Numbers and claims about models and tools carry a link to the source and a date

## Git
- Branch `main`. A push publishes immediately: commit locally, push only when asked

## Never
- `git push --force`, rewriting history, committing tokens
