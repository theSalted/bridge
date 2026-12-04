---
name: bridge-unit
description: Build a Bridge unit or change sheets in one. Copy textbook and paper sections and exercises into printable loose-leaf sheets with in-page citations, add short bridge notes, then build and hand over only the sheets to print. Use for "next unit", "make the sheets for X", "add an exercise", "insert a refresher", "fix sheet 2-3".
---

# Write or change sheets

Read first:
- `projects/<name>/bridge.md`: the prerequisite tree, misconceptions, notation, path.
- The most recent `returns/*/review.md` and `git -C projects/<name> log --oneline -15`.
- `binder.json`: which sheets the learner already holds on paper.
- `examples/backprop/units/1-chain-rule/` for the Typst idiom.

## Place it in the binder

- **Next unit on the Path:** the next whole number after the last unit.
- **A large gap found while probing or reading:** a new unit numbered between its
  neighbours, usually right in front of the unit that exposed it (in front of
  3 after 2 → 2.5; in front of 1 → 0.5).
- **A small gap or a fix in a unit:** see "Changing printed sheets" below.

Name the folder `units/<number>-<slug>/`, number its sheets 1, 2, 3, and list
it in the Path as `- \`<number>-<slug>\` — goal`, in number order.

## Probe this unit's nodes first

The tree was probed before this unit existed, and the source section you're
about to copy may use things the tree never asked about. Before writing:

1. Skim the section and list what it uses without explaining. Add any concept
   not yet in the tree as a `?` child of this unit's node.
2. Re-probe this unit's own nodes if their evidence predates the learner's
   last returned work.
3. Ask one round (as in `bridge-start` §2): one concrete question per `?`
   node, in one message. Descend breadth-first through new `gap`/`shaky`
   answers until every branch reaches `solid`.
4. Record the answers in the tree and commit. If a new gap needs its own
   unit, insert that unit in front of this one, and write it first.

## Find the material

Follow the content rules in CLAUDE.md: copy sources whole, cite on the
page, write only the glue.

1. **Pick the source.** Check `sources/` for a source that treats the topic
   rigorously and completely, preferring the original over retellings. If
   none fits, find one, record its exact version and license (read on the
   source itself), and add it to `sources/`. Prefer the treatment
   with full definitions, proofs and worked derivations, in the notation the
   learner's target uses.
2. **Pick the span: everything the nodes need.** No page budget (CLAUDE.md,
   "Depth and breadth"). Copy every section the unit's nodes need, complete,
   with all worked examples and practice items. Copy the prerequisite section
   too rather than cutting the parts that depend on it. Add a second
   treatment of each core idea from a different source.
3. **Fetch and convert.** For an OpenStax section, use
   `bin/import-openstax <source-id> <page-uuid> <project> <unit-folder> <first-sheet> <topic>`:
   it fetches, converts, packs and checks completeness. Run sections in
   book order, each starting at the sheet after the last one written. For
   any other source, save the raw text to `library/<source-id>/`, convert
   with pandoc, repair labels and figures, and compare against the original
   line by line.
4. **Pick the figures.** Keep every figure of the copied sections. For each
   core idea, look for the best existing figure in other reputable sources
   (the FM Guide, Distill, other textbooks, Wikimedia Commons) and copy it,
   cited, beside the text it illustrates. Never draw explanatory figures.
5. **Pick the further resources.** For each section's topic, use
   `resources/<topic>.toml`; research and add it if missing (CLAUDE.md,
   "Further resources"). Give every item an `anchor`: the sub-section it
   explains. They are set inline there.
6. **Pick the exercises, generously.** Use the source's own exercises, with
   its solutions: by default every exercise that has an answer or solution,
   across every category the source has. Make sure they include ones that
   reveal understanding, not just recall: predict, explain, compute small
   cases by hand, find the error, transfer.
7. **Choose the key exercises** of each section (CLAUDE.md, "House style")
   and record them in `key-exercises.toml` before importing, so the import
   marks them.

## Lay out the unit's sheets

A sheet is the front and back of one page. A unit has as many sheets as its
material needs: reading sheets in the source's order, each section followed
by its exercise sheets. Split long sections at paragraph or subsection
boundaries, one `#excerpt` per sheet, each with its own `at:`. Tell the
learner the sheet count before handing over a large unit.

The unit's first sheet is its contents table (CLAUDE.md, "House style").

**Bridge notes** (`#bridge[...]`) are the only prose you write, and they
follow the house style: one to three plain, factual sentences, no "you", no
instructions. Write one only:
- before a hard passage, naming the misconception from `bridge.md` that it
  corrects;
- where two sources meet, mapping their notation;
- where no source covers something, saying so.

**Your own exercises** (no `source:`) only probe what the source's exercises
miss, usually a misconception you've seen in this learner's returns. End
each unit with one:
`#exercise[What still feels fuzzy, or what did you have to guess at?]`.
Write a `solution:` for every exercise except the check-in, explaining the
reasoning, because reviewing against it is how you tell a slip from a
misconception.

## Changing printed sheets

Check `binder.json`: a sheet listed there is on paper. Every reprint costs
paper and filing effort, so make the smallest change that works:

1. **Prefer inserting** a new sheet next to the old one over replacing it:
   between 2-1 and 2-2 → `2-1.5`.
2. **Replace** a printed sheet only when what's on it is wrong or
   misleading. Keep the replacement's content close to the original's so old
   references stay true. Anything that no longer fits goes forward onto an
   inserted sheet, never backward.
3. **Remove** a sheet only when it's harmful. Removing never renumbers anything.

Unprinted sheets (not in `binder.json`) can be renumbered or rewritten freely.

## Build, look, hand over

1. Commit: `git -C projects/<name> add -A && git -C projects/<name> commit -m "<unit>: <what>"`.
2. `bin/bridge build projects/<name>`. Fix every error, commit again if needed.
   An overflowing sheet means: split it with an inserted sheet.
3. Fix every page `build` lists as ending early inside a section. Render
   pages to PNG and **look at them** at reading size: nothing stranded or
   cut off, math legible, nothing cramped. Then run the fresh-context
   review (CLAUDE.md, "House style", checks before handing over).
4. Give the learner `projects/<name>/build/update.pdf` (print two-sided) and
   the filing list from the build output.
5. When they confirm it's printed and filed: `bin/bridge printed projects/<name>`.
