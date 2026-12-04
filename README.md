# Bridge

Prompts, skills and tooling that let an agent bridge **what you understand** to
**what you want to understand**. It diagnoses where you are, plans a path,
assembles printable sheets for a loose-leaf binder from open textbooks, reads your work, and adapts
by inserting exactly the sheets you need.
The current focus is mathematics and machine learning.

## Setup

```
brew install typst pandoc poppler
```

## Use

Open this folder in Claude Code and say what you want to understand. The
skills in `.claude/skills/` drive the loop:

| skill           | does                                                              |
|-----------------|-------------------------------------------------------------------|
| `bridge-start`  | probe what you know, level by level; create the project and path  |
| `bridge-unit`   | write or change sheets, build, hand over only what needs printing |
| `bridge-review` | read returned work (photos are fine), update the map and path     |

By hand:

```
bin/bridge new linear-algebra-for-ml        # projects/linear-algebra-for-ml, its own git repo
bin/bridge build projects/linear-algebra-for-ml
bin/bridge printed projects/linear-algebra-for-ml
bin/bridge build examples/backprop          # the reference project
```

## The binder

Modelled on loose-leaf legal services and aircraft manuals:

- **The sheet is the unit.** One piece of paper, printed two-sided. Content
  never flows between sheets, so only changed sheets are ever reprinted.
- **Sheet ID `unit-sheet`**, e.g. `2-2`, printed in the top right corner of every page,
  with a **dot on the front** and none on the back.
- **Insert anywhere** with decimals: `2.5-1` goes between units 2 and 3,
  `2-1.5` between sheets 2-1 and 2-2, and `0.5-1` before everything. Nothing
  printed is ever renumbered.
- **Updates are small.** `build/update.pdf` holds only new and changed sheets,
  with filing instructions (`insert 2-1.5 after 2-1`, `replace 2-2`,
  `remove 3-1`). `binder.json` tracks what is in your binder.
- **Every sheet is stamped** with the git revision it was printed from. Each
  project is its own git repo in the gitignored `projects/` folder.

## Content: published sources, copied and cited

The material is copied from textbooks, papers and lecture notes for personal
study, in whole sections, with as little abridgement as possible. Each
excerpt carries its full citation on the page: authors, title, edition,
section, original page numbers, link, license, and whether anything was
changed. The agent's own words appear only as short, visibly marked
**Bridge** notes. `sources/` records each source's exact version and license.
Material that isn't openly licensed stays in the private `projects/` folder;
`examples/` uses open sources only.

**Further resources** sit inline, beside the sub-section they explain: 3–5
reputable videos, lectures, interactives, blogs and papers per topic, each
with a QR code to scan. They come from `resources/<topic>.toml`, shared across
projects. Exercises are set like a textbook, with no answer space: you work in
your own notebook, labelling answers with sheet ID and exercise ("1-12,
Exercise 7"). Answers are in `build/solutions.pdf`; where the book gives none,
the agent checks your work. Graphical and technology exercises need a
graphing tool such as desmos.com/calculator.

Every binder follows one opinionated house style: pages like a well-made
printed textbook, almost no agent prose, every section complete and starting
on a new page. The rules are in `CLAUDE.md` ("House style").

Tools: `brew install typst pandoc poppler` (pandoc converts a source's LaTeX or
Markdown to Typst; poppler's `pdftotext` checks page numbers in source PDFs).

Paper size is set once at the top of `template/bridge.typ` (`us-letter`).
See `CLAUDE.md` for the full rules.
