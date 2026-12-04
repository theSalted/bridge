---
name: bridge-review
description: Review a learner's completed Bridge sheets (photos, scans, or typed answers), give feedback, update the learner model, and decide which sheets to insert, replace or add. Use when the learner returns work, uploads photos of sheets, or says "I finished the exercises".
---

# Review returned work

## 1. File the return

Save the photos/scans of the learner's notebook into
`projects/<name>/returns/<YYYY-MM-DD>/`. Exercises have no answer space on
the sheets; the learner labels each answer with the sheet ID and exercise
("1-12, Exercise 7"), which identifies the exercise and its sheet.

Review against what the learner actually had:

```
git -C projects/<name> show <rev>:units/<unit>-<slug>/<sheet>.typ
```

## 2. Read every answer for the model behind it

For each exercise, decide what the answer shows:

- **Solid**: correct, and the reasoning shows the mechanism.
- **Slip**: the model is right but there's an arithmetic or notation error. Mention it and move on.
- **Gap**: they couldn't do it, or left it blank. Something is missing.
- **Misconception**: a consistent wrong model. Quote the exact words or step
  that shows it. This is the most valuable thing an exercise can find.

A correct answer reached by wrong reasoning is a misconception, not a success.
Read the working, not just the final line. Read the check-in closely, since
it's the learner telling you directly. Notes scribbled in the margins of
reading sheets count too.

## 3. Write `review.md`

In the same returns folder, write one entry per exercise, named by sheet and
description ("2-3, three-link chain rule"): the verdict and the evidence. Then
2–4 lines of overall picture.

## 4. Update the map

Edit `bridge.md`:
- Update node statuses in the **Prerequisite tree**, citing the evidence
  (`2-3, 2026-12-02`): `solid` when the work shows the mechanism.
- Add or resolve **Misconceptions**, quoted.
- **A newly revealed gap is a new node.** Add it to the tree as `gap`, then
  probe its children in chat, breadth-first as in `bridge-start` §2, before
  planning anything for it. Don't guess how deep the hole goes.
- Revise the **Path** to follow the tree (dependency order), and decide the
  binder changes:
  - **A large gap or a blocking misconception** gets a new unit inserted in
    front of where it's needed (e.g. `2.5-matrix-shapes`).
  - **A small gap** gets an inserted sheet in the existing unit (e.g. `2-1.5`).
  - **Something outgrown** gets planned units dropped from the Path. Printed
    sheets stay unless they're harmful.
  - Re-sketch the far end if the target has shifted.
- Revisit the **key exercises** of sections not yet printed in light of the
  new evidence (`key-exercises.toml`). A printed sheet keeps its marks.

## 5. Commit, then talk to the learner

```
git -C projects/<name> add -A && git -C projects/<name> commit -m "review <date>: <one-line finding>"
```

Tell the learner, briefly and specifically: what is solid now, and the one or
two things to fix, explained through *their own* answer. Then say what comes
next and which sheets will be added. Continue with `bridge-unit` to write them.
