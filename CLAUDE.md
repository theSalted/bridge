# Bridge

Bridge helps a person get from what they already understand to what they
want to understand. The agent finds where the learner actually is, plans a
path, and assembles the material as sheets for a physical loose-leaf binder,
copied from textbooks and papers for personal study, cited on the page. The agent
writes as little as possible itself. The learner reads and works on paper. The
agent reads what comes back, then inserts, replaces or adds sheets. This is for
hard, detailed learning. The current focus is mathematics and machine learning.

## Layout

```
CLAUDE.md                     this file: rules for every project
.claude/skills/               bridge-start, bridge-unit, bridge-review
bin/bridge new <name>         create projects/<name> as its own git repo
bin/bridge build <project>    check sheets; build PDFs, the update and filing list
bin/bridge printed <project>  record the update as printed and filed in the binder
bin/import-openstax           import one OpenStax section as finished sheets
template/bridge.typ           the Typst layout (sheets, excerpts, bridge notes, exercises)
sources/<id>.toml             registry of sources (exact version and license)
resources/<topic>.toml        further resources per topic (videos, courses, blogs, papers) with QR codes
template/project/             files copied into every new project
examples/backprop/            a small reference project. Copy its patterns.
projects/                     gitignored. One subfolder per learner project.
```

A project:

```
projects/<name>/
  bridge.md                   learner model + Path (the source of truth)
  key-exercises.toml          the key exercises chosen per imported section
  binder.json                 what is in the learner's physical binder (written by `printed`)
  units/<unit>-<slug>/
    <sheet>.typ               one file per sheet, e.g. units/2.5-matrix-shapes/1.typ
  library/<source-id>/        raw text fetched from sources, exactly as downloaded
  returns/<YYYY-MM-DD>/       photos/scans of completed work + review.md
  build/                      gitignored: binder.pdf, solutions.pdf, sources.md, update.pdf, filing.txt
```

## The loop

1. `bridge-start`: pin down the target, then probe the prerequisite tree in
   chat, one breadth-first round of questions per level, until every branch
   reaches solid ground. The Path is the tree's gaps in dependency order.
2. `bridge-unit`: probe the unit's own nodes again (sources use things the
   tree never asked about), then copy the material, build it, commit it, and
   hand over the sheets to print.
3. The learner reads and works on paper.
4. `bridge-review`: read the returned work and update the tree. New gaps are
   probed recursively before anything is planned for them.
5. Repeat from 2.

The tree in `bridge.md` is the map. Never mark a node `solid` from a
self-rating, only from an answer that shows the mechanism.

## The binder: loose-leaf sheets

The material is a loose-leaf binder, and the **sheet** is the unit of
everything. A sheet is one piece of paper printed on both sides, and it is the
only thing that ever gets printed, replaced or removed. Paper matters: never
reprint more than the sheets that changed.

**Sheet ID: `<unit>-<sheet>`**, e.g. `2-2`, `2.5-1`. It comes from the folder
and file name (`units/2.5-matrix-shapes/1.typ` is sheet `2.5-1`), and it is
printed in the top right corner of both sides. The front shows a dot
after the ID; the back does not.

- Both parts are positive decimals without trailing zeros. Sort by unit, then
  sheet, numerically (2.15 comes before 2.2).
- **Append:** the next whole number (new unit `4`; new last sheet `3-3`).
- **Insert anywhere, including at the front:** the shortest decimal strictly
  between the neighbours. Between 2 and 3 → 2.5; between 2 and 2.5 → 2.2;
  before 1 → 0.5. Several at once spread evenly: between 2 and 3 → 2.2, 2.4, 2.6.
- **A printed ID never changes meaning.** Don't renumber or move a printed
  sheet's file, and don't reuse the ID of a removed sheet.
- There are no other IDs: no block keys, no exercise numbers. Cross-reference a
  sheet with `#see("2-2")`. To talk about a block, use its sheet and a
  description ("the second exercise on 2-2").

**Units** group sheets on one topic, like tabs in the binder. A large gap in
the learner's knowledge gets a new unit inserted where it belongs, often in
front of the unit that exposed it. A small gap gets a new sheet inside a unit.

**Content never flows between sheets.** Each file must fit on one sheet
(front + back); `bin/bridge build` fails otherwise. To add material to a
printed sheet that is full, keep that sheet unchanged, or replace it, and put
the new material on an inserted sheet right after it. Content only moves
forward to an adjacent inserted sheet, so old printed references to a sheet
still land next to the content.

**Printing an update:**
1. Commit the sheet changes.
2. `bin/bridge build projects/<name>`. It writes `build/update.pdf` (only new
   and changed sheets, in binder order) and prints filing instructions:
   ```
   insert   0.5-1   at the front
   insert   1-1.5   after 1-1
   replace  1-2
   remove   2-1
   ```
3. Give the learner `update.pdf` (print two-sided) and the filing list.
4. When they confirm they've printed and filed it, run
   `bin/bridge printed projects/<name>`. It records the binder state in
   `binder.json` and commits it.

## Git: every project is its own repo

`projects/` is ignored by this repo. Each `projects/<name>` has its own history.

- Commit after every meaningful change, starting the message with its scope:
  `1-chain-rule: insert 1-1.5 with a worked 2-link example`, `bridge: insert
  unit 0.5-derivatives after review`.
- Each printed page shows "ref <commit>" (top right, beside the sheet ID): the last commit that changed that sheet. The learner cites a page as sheet ID + ref,
  so `git show <rev>:units/<unit>/<sheet>.typ` shows exactly what the learner has.
- Explore with `git -C projects/<name> log`, `diff`, and `show`. Roll back by
  `git -C projects/<name> restore --source <rev> -- <path>`, then commit. Never
  rewrite history (no reset --hard, rebase or amend): printed revisions must
  stay resolvable. A rollback of a printed sheet is just a `replace` in the
  next update.
- Template and skill changes belong to this repo, not to a project.

## Content: copy published sources, write little

The material comes from existing published resources (textbooks, papers,
lecture notes), copied whole and cited where it appears. Published, reviewed
text beats anything the agent writes.

**The agent's role differs by sheet.**
- **In reading sheets it is an editor.** It chooses sources, spans and order,
  and writes only short bridge notes and notation maps.
- **In worksheets it has more authority to write** exercises that probe this
  learner. Even there, a coherent, good exercise set from a source comes first.

In order of preference:

1. **Copy a whole section verbatim** from a source: `#excerpt`.
2. **Copy with cuts** only when the whole section can't work, e.g. part of it
   depends on material the learner doesn't need. Mark every cut in the text
   with `[…]` and say what was cut in `changes:`. Prefer adding the missing
   prerequisite (another excerpt, maybe a new unit) over cutting.
3. **Write it yourself** (`#bridge`) only for:
   - connecting the source to the learner's solid ground (nodes in the tree);
   - what to watch for, and known misconceptions;
   - mapping notation between two sources;
   - a short transition.

   Exercises follow the same order: the source's own exercises first, your own
   (an `#exercise` without `source:`) only to probe what the source's
   exercises miss. If no source covers something, say so in a bridge note
   before writing it yourself.

**Depth and breadth: no page budget.** The goal is full, in-depth and broad
understanding, so never trade content for paper:
- Copy every section a unit's nodes need, complete: all of its text, worked
  examples, "try it" items and figures. Never select subsections to save space.
- Give every core idea at least two treatments from different sources, e.g. a
  rigorous textbook and an ML-oriented one, with a bridge note saying what the
  second adds.
- Copy exercises generously: every category the source has (conceptual,
  computational, graphical, applied, proof), by default all exercises that come
  with answers or solutions.
- Paper saving applies only to reprints (replace and insert the minimum
  sheets). It never limits what a unit teaches.

**Figures come from sources too.** Every figure, graph and diagram in the
reading is copied from a reputable source and cited like text, never drawn by
the agent. Use the copied section's own figures. Where a better figure of
the same idea exists elsewhere (e.g. the Flow Matching Guide's flow
illustrations, a Distill article, a textbook's diagram, Wikimedia Commons),
copy that too, as its own `#excerpt` whose `at:` names the figure ("Figure 7,
§3.5, p. 13"). The agent may draw only for its own exercises (a blank axis, a
grid to sketch on), never to explain.

**What counts as a good source** (for copied material and further resources
alike): reputable, and good for systematic learning.
- open university courses (MIT OCW, Stanford, MIT 6.S184)
- textbooks
- curated learning resources
- blogs from major companies or research labs
- papers that introduce or survey a topic
- universally recognised self-learning channels with a distinctive approach
  (3Blue1Brown, StatQuest, Steve Brunton)

Avoid one-off creators and content farms.

**Further resources, every topic, inline.** 3–5 resources per topic that
expand, supplement, or show it another way, each set as a small panel with a
QR code (`#resource("<topic>", i)`) right after the sub-section it explains,
not in a separate block. Each item's `anchor` names that sub-section of the
copied section ("" = after the section's introduction). It mixes video, lecture
or course, interactive, article or blog, and paper. The items live in this
repo's `resources/<topic>.toml`, shared by every project. When a topic has
no file yet, research one before writing the unit:
- verify every URL resolves and matches its title;
- use canonical YouTube `watch?v=` or `playlist?list=` links;
- record the length, and one line on what the item adds (for choosing
  items; the page prints only the title and creator);
- set `checked` to the date.

`bin/import-openstax` takes the topic as an optional last argument and places
each item after its anchor sub-section; it fails on an anchor that isn't one.

**Choosing sources.** For hard, detailed learning, prefer rigorous and
complete treatments (definitions, proofs, worked derivations) over popular
summaries. Prefer the source the learner's target depends on, e.g. the book
whose notation their target paper uses. Keep one unit in one source where you
can. When two sources meet, add a bridge note mapping their notation.

**Any source, for personal use.** Binders are private study material for one
learner, so any book or paper may be copied into a project, openly licensed
or not: the best treatment wins. What changes with the license:
- **Where it may live.** Material that is not openly licensed goes only into
  `projects/` (gitignored, never pushed to a public remote). Anything in this
  repo, such as `examples/`, uses openly licensed sources only.
- **What the page says.** The license is recorded exactly in `sources/` and
  printed in the unit's attribution on its contents sheet, e.g. "arXiv non-exclusive license 1.0" or
  "© Cambridge University Press". Nobody should mistake a personal copy for
  a redistributable one.
- Prefer the original over secondary retellings. Where an open source is
  as good, prefer it.

`sources/README.md` records which sources are openly licensed and the
per-version rules for arXiv papers (licensed per version: one entry per
version) and Distill articles (licensed per article).
To add a source, write `sources/<id>.toml` in this repo: `title`, `authors`,
`edition` (the exact version), `url`, `license`, `license_url`, `fetch` (where
to get the raw text), and optionally `short` (a short title for headers) and
`per_excerpt_url = true` for sources that change, where each excerpt must
link its exact version. Examples: Wikipedia oldid permalinks, git commits.

**Copying faithfully.**
- Fetch the source's own text, never retype it: LaTeX, PreTeXt or Markdown
  from its repository at a fixed commit, or else its HTML. Save the raw file
  under `library/<source-id>/` in the project and commit it, with the URL and
  version in the commit message.
- Convert with pandoc: `pandoc -f latex -t typst` (or `-f markdown`,
  `-f html`). Then repair only what conversion lost: environment labels
  ("Definition 3.2 (Chain rule)"), cross-references, figures.
- Keep the source's own numbering inside the text ("Theorem 3.4", "Figure
  2.1"). It is a locator into the original. Leave its references to parts
  you didn't copy as they are; the citation leads to them.
- A section's title in the binder drops the source's section number
  ("Exponents and Scientific Notation", not "1.2 Exponents…"). The binder
  orders sections its own way, and mixed sources would repeat numbers. The
  citation at the foot of the page keeps "§1.2".
- Copy the figures that go with the text, saved in the unit folder.
- Before building, read the result against the original line by line, every
  equation included.

**Citing on the page.** Every `#excerpt` and every sourced `#exercise` takes
`source:` (registry id) and `at:` (section number and title, plus the
original's page numbers when it has fixed pages, e.g.
`"§3.6 The Chain Rule, pp. 285–287"`). Add `url:` with a deep link to the
section when one exists.

The full citation is printed once, not on every page: the excerpt that
begins a section of a source takes `cite:` (the whole section, e.g.
`"§1.4 Composition of Functions, pp. 81–98"`), and the footer of the page
where it begins carries the full citation (authors, title, edition, that
locator, link, license, "verbatim" or the changes). Later excerpts of the
same section print no citation; their `at:` (the sheet's own span) stays in
the file as the record. Elsewhere the footer only notes `changes:`, where a
passage was cut or changed. A sourced exercise standing on its own is cited
where it stands. The unit's contents sheet also lists every source's full
attribution. Keep `at:` and `cite:` to the locator: no answer-key pages, no
archive versions.

An excerpt can't span sheets: split a long section at a paragraph or
subsection boundary into several excerpts on consecutive sheets, each with
its own `at:`. `build/sources.md` lists every source used and the sheets it
went into.

## Writing a sheet

- Each sheet file starts with `#import "/template/bridge.typ": *` and holds
  content only: `#excerpt(...)` for copied material, `#bridge[...]` for the
  agent's own words, `#exercise(...)`, plus headings. See
  `examples/backprop/units/1-chain-rule/` for the idiom.
- Math in Typst syntax: `$(dif y)/(dif x)$`, `$bold(W)$`, `$sum_(i=1)^n$`.
  Copied math stays in the source's notation; bridge notes follow the
  project's Notation section in `bridge.md`.
- Exercises: `#exercise(source: "...", at: "Exercise 3.6.12", solution: [...])[question]`,
  set compactly as a textbook sets them, with no answer space: the learner
  works in a notebook and labels each answer with the sheet ID and exercise
  ("1-12, Exercise 7"). An exercise never splits across pages.
- The page is the product. Render and look before handing anything over:
  `typst compile --root . projects/<name>/build/binder.typ projects/<name>/build/page-{p}.png --ppi 80`.

## House style

Bridge is opinionated: every binder looks like this, whoever runs the
session. The standard is a well-made printed textbook. Change these rules
here, never per project or per session.

**Words on paper: almost none of the agent's.**
- No orientation prose ("this unit covers…", "why this matters"), no
  instructions to the learner ("work every exercise in a notebook…"), no
  "you", no selling, no evaluative words. Instructions go in chat or the
  README.
- A unit's first sheet is its contents: the unit title and `#contents()`,
  nothing else. `bin/bridge build` fills in the rows (start sheet, section
  title, source) from the sheets, so it never goes stale. The column is
  "Source": a source may be a book, a paper, a course or a blog post.
- A bridge note is one to three plain, factual sentences. The template labels
  it "Editor's note".
- A further resource prints only its QR code, title and creator. Its kind,
  length and `why` stay in the TOML, for choosing.
- No helper text: no "scan to open", no "printed version", no dates, no
  parenthetical labels such as "(written for this binder)" or "(Check-in)".
- The agent's own exercises look like any other: numbered 1, 2, 3 on their
  sheet, with no label. A worksheet or check-in has no note telling the
  learner how to work; the sheet's title is enough.

**Look.**
- Typography after the Flow Matching Guide: serif body, sans headings, one
  blue. US Letter.
- Few boxes, no cards, no decorative rules. Examples as OpenStax prints them:
  a small tag, a bold title, thin rules above and below. Try It, How To,
  Q&A, Media and Learning Objectives get a label in the left margin. Only a
  definition or key-rule box gets a light panel, with its title on its own
  line in blue. Every such box of the source is copied: definitions are
  what a reader looks for first.
- Generous spacing; nothing is hard to read. Paragraph spacing clearly
  exceeds line spacing. Display math, examples and notes have air around
  them. Exercise rows are spaced from the ink, so tall fractions and radicals
  never touch the row above or below.
- Exercises as a textbook sets them: bold number run in, short ones two or
  three to a row, no answer space.
- **Key exercises.** In every section, the agent marks the most valuable
  exercises with `key: true`; their number prints white on a blue tag.
  These are the ones to do first. Take about 15–20% of the section (5 to
  15), at least one from every category, Verbal included. Prefer those that
  test this learner's gaps and misconceptions in `bridge.md` and the
  mechanisms the target needs later. Prefer explaining, predicting and
  combining ideas over repeated drill: one of near-duplicates. Prefer
  exercises with answers. For an imported section, the choice lives in
  `projects/<name>/key-exercises.toml` (`[<source-id>."<section>"]
  exercises = [...]`, `why = "..."`), which `bin/import-openstax` applies;
  on hand-written sheets, write `key: true` directly. Revisit the choice
  after each review.
- Copied text keeps the source's typography: lettered parts ⓐ ⓑ, numbers as
  printed (1,024; $13,801; the point (3, 375)).

**Pages.**
- Every section (e.g. §1.2) starts on a new page. That is the back of the
  previous section's last sheet when the section ends on its front, else a
  new sheet.
- Inside a section, no page ends with a large empty area: books adjust layout
  until there is no gap. The tools for this are pulling blocks back to the
  previous sheet, continuing a paragraph at a sentence boundary, and floating
  figures to the top of the next page. Never cut content, and never tighten
  spacing below readable, to fill a page. Don't justify pages with
  fractional spacing (`v(1fr)`): Typst 0.15 overlaps lines on a full page.
- `bin/bridge build` reports page fill and lists pages that end early inside
  a section. Fix them before handing over.

**Completeness.** Every example, Try It, exercise, figure and paragraph of a
copied section is on the sheets. `bin/import-openstax` fails otherwise. For
other sources, check the same by counting against the original.

**Checks before handing over.**
1. Render pages and look at them, at reading size, not only as thumbnails.
2. For a new layout or a new kind of source, render one section as a sample
   and show it to the learner before rolling out a whole unit.
3. Before a unit goes to print, start a subagent with no context to sample
   the whole PDF for design faults: cramped or touching lines, stranded
   headings, gaps, conversion debris, agent prose that breaks the rules
   above. It reports by sheet ID. Fix what it finds.
